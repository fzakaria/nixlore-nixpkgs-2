From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Tue, 17 Jan 2023 22:07:55 +0000
Message-ID: <205364.rc1072878535@nixpkgs.nixlore.dev>
In-Reply-To: <205364.rc1071603869@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.rc1071603869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1072878535
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catppuccin/default.nix b/pkgs/development/python-modules/catppuccin/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-mHNuV3yIuFL2cixDOr+//+/b9iD2fN82cfLzZkegxKc=";
> +  };
> +
> +  propagatedBuildInputs = [ pygments ];
> +
> +  doCheck = true;
> +  pythonImportsCheck = [ "catppuccin "];

Indeed. Thanks.
