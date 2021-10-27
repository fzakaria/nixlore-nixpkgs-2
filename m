From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client "Launch on System Startup" links by using a absolute path to the nextcloud-client executable
Date: Wed, 27 Oct 2021 20:47:53 +0000
Message-ID: <141816.c953298783@nixpkgs.nixlore.dev>
In-Reply-To: <141816@nixpkgs.nixlore.dev>
References: <141816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141816#issuecomment-953298783
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, yes the current nextcloud-client does in fact work for me.
Have you tried deleting `~/.cache/Nextcloud`? that usually fixes the crashing problem, which btw it has been mentioned in plenty of issues in nixpkgs before.
https://github.com/NixOS/nixpkgs/issues?q=nextcloud++segfault
