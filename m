From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tvbrowser: clean up derivation file
Date: Sun, 05 Mar 2023 22:33:48 +0000
Message-ID: <219386.rc1125746967@nixpkgs.nixlore.dev>
In-Reply-To: <219386.rc1124967321@nixpkgs.nixlore.dev>
References: <219386@nixpkgs.nixlore.dev> <219386.rc1124967321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219386#discussion_r1125746967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -269,8 +269,6 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [Xastir](https://xastir.org/index.php/Main_Page) can now access AX.25 interfaces via the `libax25` package.
>  
> -- `tvbrowser-bin` was removed, and now `tvbrowser` is built from source.

Drop in replace alias are not worthy release notes. If it isn't drop in, then the alias would be a throw.
