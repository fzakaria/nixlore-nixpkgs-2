From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sievelib: 1.1.1 -> 1.2.1
Date: Wed, 10 Nov 2021 09:49:39 +0000
Message-ID: <145329.rc746421423@nixpkgs.nixlore.dev>
In-Reply-To: <145329.patch.1c2b368fcf22@nixpkgs.nixlore.dev>
References: <145329@nixpkgs.nixlore.dev> <145329.patch.1c2b368fcf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145329#discussion_r746421423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sievelib/default.nix b/pkgs/development/python-modules/sievelib/default.nix
> @@ -1,37 +1,36 @@
> [...]
> -      sha256 = "0vaj73mcij9dism8vfaai82irh8j1b2n8gf9jl1a19d2l26jrflk";
> -    })
> -    (fetchpatch {
> -      name = "requirements-in-setup-py.patch";
> -      url = "https://github.com/tonioo/sievelib/commit/91f40ec226ea288e98379da01672a46dabd89fc9.patch";
> -      sha256 = "0hph89xn16r353rg6f05bh0cgigmwdc736bya089qc03jhssrgns";
> -    })
> +  buildInputs = [

This should be nativeBuildInputs.
