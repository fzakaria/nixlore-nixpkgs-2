From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {fprintd,libfprint}-tod: init, plus libfprint-2-tod1-goodix: init at 0.0.6
Date: Wed, 25 Nov 2020 19:21:40 +0000
Message-ID: <104915.rc530596095@nixpkgs.nixlore.dev>
In-Reply-To: <104915.patch.76558714f389@nixpkgs.nixlore.dev>
References: <104915@nixpkgs.nixlore.dev> <104915.patch.76558714f389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104915#discussion_r530596095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-tod/default.nix b/pkgs/development/libraries/libfprint-tod/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv
> +, libfprint
> +, fetchFromGitLab
> +}:
> +
> +# for the curious, "tod" means "Touch OEM Drivers" meaning it can load
> +# external .so's.
> +libfprint.overrideAttrs ({ ... }: rec {

I am very confused by this.
