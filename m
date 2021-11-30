From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monai: init at 0.8.0
Date: Tue, 30 Nov 2021 21:25:50 +0000
Message-ID: <147538.rc759672028@nixpkgs.nixlore.dev>
In-Reply-To: <147538.rc759564918@nixpkgs.nixlore.dev>
References: <147538@nixpkgs.nixlore.dev> <147538.rc759564918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147538#discussion_r759672028
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "monai";
> +  version = "0.8.0";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  format = "wheel";
> +
> +  # building from source with Ninja attempts to access network, so use PyPI wheel instead

Now built from source instead of wheel.
