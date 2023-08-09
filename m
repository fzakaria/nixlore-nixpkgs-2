From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate, part 3
Date: Wed, 09 Aug 2023 19:36:41 +0000
Message-ID: <247977.rc1289110140@nixpkgs.nixlore.dev>
In-Reply-To: <247977.rc1288233788@nixpkgs.nixlore.dev>
References: <247977@nixpkgs.nixlore.dev> <247977.rc1288233788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247977#discussion_r1289110140
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/proxmox-backup-client/default.nix b/pkgs/applications/backup/proxmox-backup-client/default.nix
> @@ -16,38 +16,45 @@
> [...]
> +in
> +
>  rustPlatform.buildRustPackage rec {
>    pname = "proxmox-backup-client";
> -  version = "3.0.1";
> +  inherit version;
>  
> -  srcs = [

> For now I will allow this usage of "let against rec".

I don't disagree with the technical reason but what makes you think you hold the authority to decide that yourself, you wording just sounds very unfriendly and alternative less.
