From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seahub fails to start
Date: Thu, 23 Jun 2022 10:04:03 +0000
Message-ID: <173825.c1164219220@nixpkgs.nixlore.dev>
In-Reply-To: <173825@nixpkgs.nixlore.dev>
References: <173825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173825#issuecomment-1164219220
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell from https://forum.seafile.com/t/seafile-community-edition-9-0-is-ready-for-test/15430 seaf-server 9.0 switched only the http component to golang and that component is turned off by default. We can think about building and enabling the new component later and focus on packaging the new version of seaf-server and seahub.
