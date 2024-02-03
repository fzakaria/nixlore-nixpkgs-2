From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macvim: 8.2.3455 -> 178
Date: Sat, 03 Feb 2024 23:51:04 +0000
Message-ID: <260094.rc1477141327@nixpkgs.nixlore.dev>
In-Reply-To: <260094.patch.5c5dd69859a8@nixpkgs.nixlore.dev>
References: <260094@nixpkgs.nixlore.dev> <260094.patch.5c5dd69859a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260094#discussion_r1477141327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -28,13 +38,13 @@ in
> [...]
> +  version = "r178";
>  
>    src = fetchFromGitHub {
>      owner = "macvim-dev";
>      repo = "macvim";
> -    rev = "snapshot-172";
> -    sha256 = "sha256-LLLQ/V1vyKTuSXzHW3SOlOejZD5AV16NthEdMoTnfko=";
> +    rev = "release-178";

This should be derived from version
