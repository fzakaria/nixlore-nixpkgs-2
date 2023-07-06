From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Thu, 06 Jul 2023 09:51:55 +0000
Message-ID: <231989.rc1254208266@nixpkgs.nixlore.dev>
In-Reply-To: <231989.rc1254086817@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev> <231989.rc1254086817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#discussion_r1254208266
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpib-ctypes/default.nix b/pkgs/development/python-modules/gpib-ctypes/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "gpib_ctypes";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-c9l6TNmM4PtbvopnnFi5R1dQ9o3MI39BHHHPSGqfjCY=";
> +  };
> +
> +  nativeBuildInputs = [

Have able to build also without it. Will update the derivation.
