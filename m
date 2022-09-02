From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 02 Sep 2022 15:00:25 +0000
Message-ID: <189318.rc961774856@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc961502799@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc961502799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r961774856
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -179,6 +181,8 @@ Use `configure.packages` instead.
>  
>  - memtest86+ was updated from 5.00-coreboot-002 to 6.00-beta2. It is now the upstream version from https://www.memtest.org/, as coreboot's fork is no longer available.
>  
> +- Option descriptions, examples, and defaults writting in DocBook are now deprecated and will generate informational messages during the documentation build. Using CommonMark is preferred and will become the default in 23.05.

while yes, markdown support for options is new in the scheme of things, it's been known for a good while now that docbook is on the way out. for that reason we'd much rather skip what you propose for 22.11. perhaps we could make the process easier on users by adding an option to disable the deprecation warnings?

dunno. we honestly don't have the energy to fight for doing this quickly, we just want the docs build to not take ten minutes each time. may someone else decide.
