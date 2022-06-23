From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seahub fails to start
Date: Thu, 23 Jun 2022 17:19:15 +0000
Message-ID: <173825.c1164673159@nixpkgs.nixlore.dev>
In-Reply-To: <173825@nixpkgs.nixlore.dev>
References: <173825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173825#issuecomment-1164673159
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I can tell from https://forum.seafile.com/t/seafile-community-edition-9-0-is-ready-for-test/15430 seaf-server 9.0 switched only the http component to golang and that component is turned off by default. We can think about building and enabling the new component later and focus on packaging the new version of seaf-server and seahub.

That's a good point, thanks for bringing that up, I assumed they already switched to the new component.

I gave a quick look at the 9.0x update, it seems to run properly in a test container (branch [here](https://github.com/greizgh/nixpkgs/tree/update-seafile) if you want to test).
What's left to do now is to figure out a proper way to run the appropriate migrations in the service.
