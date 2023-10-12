From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.22.0 -> 0.23.0
Date: Thu, 12 Oct 2023 21:41:34 +0000
Message-ID: <259745.rc1357453548@nixpkgs.nixlore.dev>
In-Reply-To: <259745.patch.70c8adce8d3b@nixpkgs.nixlore.dev>
References: <259745@nixpkgs.nixlore.dev> <259745.patch.70c8adce8d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259745#discussion_r1357453548
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo/default.nix b/pkgs/applications/networking/kubo/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildGoModule rec {
>    pname = "kubo";
> -  version = "0.22.0"; # When updating, also check if the repo version changed and adjust repoVersion below
> +  version = "0.23.0"; # When updating, also check if the repo version changed and adjust repoVersion below
>    rev = "v${version}";
>  
> -  passthru.repoVersion = "14"; # Also update kubo-migrator when changing the repo version

Migrator was updated at commit https://github.com/NixOS/nixpkgs/commit/888e3d7d5a0556ff0929802214a5d1f5e3b85839

Merged to the main branch at commit https://github.com/NixOS/nixpkgs/commit/7c190346f14a0dd6bf8c00a32f681de53a598ea7
