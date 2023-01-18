From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Wed, 18 Jan 2023 12:36:42 +0000
Message-ID: <205364.rc1073479718@nixpkgs.nixlore.dev>
In-Reply-To: <205364.rc1071603720@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.rc1071603720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1073479718
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catppuccin/default.nix b/pkgs/development/python-modules/catppuccin/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-mHNuV3yIuFL2cixDOr+//+/b9iD2fN82cfLzZkegxKc=";
> +  };
> +
> +  propagatedBuildInputs = [ pygments ];
> +
> +  doCheck = true;

@SuperSandro2000 thoughts on this?
