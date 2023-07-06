From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Thu, 06 Jul 2023 08:06:29 +0000
Message-ID: <231989.rc1254086817@nixpkgs.nixlore.dev>
In-Reply-To: <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev> <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#discussion_r1254086817
X-GitHub-Login: kirillrdy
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

I was able to build this derivation without any of those nativeBuildInputs, are they necessary ?
