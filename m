From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to go 1.18 by default for 22.05
Date: Sun, 22 May 2022 09:48:19 +0000
Message-ID: <168534.c1133858629@nixpkgs.nixlore.dev>
In-Reply-To: <168534@nixpkgs.nixlore.dev>
References: <168534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168534#issuecomment-1133858629
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like we'll be heading for a branch-off without this critical separation from the soon to be EOL 1.17 release.

- 1.16 needs to be removed
  - https://github.com/NixOS/nixpkgs/pull/168480
- The default needs to migrate to 1.18
  - can someone pick up https://github.com/NixOS/nixpkgs/pull/164320?

CCing golang team:
- @c00w 
- @cstrahan 
- @Frostman 
- @kalbasit 
- @Mic92 
- @orivej 
- @rvolosatovs 
- @zowoq
