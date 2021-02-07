From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 07:27:07 +0000
Message-ID: <112262.rc571571373@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.b4146e0bc4f3@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.b4146e0bc4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571571373
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffc/default.nix b/pkgs/development/python-modules/ffc/default.nix
> @@ -0,0 +1,52 @@
> +{ stdenv
> +, lib
> +, fetchurl
> +, python3Packages

explicitly state required Python packages as parameters
