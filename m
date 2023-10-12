From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/projecteur: init
Date: Thu, 12 Oct 2023 17:34:50 +0000
Message-ID: <260702.rc1357167988@nixpkgs.nixlore.dev>
In-Reply-To: <260702.patch.e252379568ab@nixpkgs.nixlore.dev>
References: <260702@nixpkgs.nixlore.dev> <260702.patch.e252379568ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260702#discussion_r1357167988
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/projecteur/default.nix b/pkgs/os-specific/linux/projecteur/default.nix
> @@ -10,27 +17,36 @@ mkDerivation rec {
>      repo = "Projecteur";
>      rev = "v${version}";
>      fetchSubmodules = false;
> -    sha256 = "sha256-kg6oYtJ4H5A6RNATBg+XvMfCb9FlhEBFjfxamGosMQg=";
> +    hash = "sha256-kg6oYtJ4H5A6RNATBg+XvMfCb9FlhEBFjfxamGosMQg=";

is there a reason for hash over sha256? (just asking out of curiousity)
