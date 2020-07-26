From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pwntools + unicorn update
Date: Sun, 26 Jul 2020 20:37:53 +0000
Message-ID: <93927.rc460570796@nixpkgs.nixlore.dev>
In-Reply-To: <93927.patch.8b633d8b3c6d@nixpkgs.nixlore.dev>
References: <93927@nixpkgs.nixlore.dev> <93927.patch.8b633d8b3c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93927#discussion_r460570796
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unicorn-emu/default.nix b/pkgs/development/libraries/unicorn-emu/default.nix
> @@ -1,18 +1,29 @@
> [...]
>  
>    src = fetchurl {
>      url    = "https://github.com/unicorn-engine/unicorn/archive/${version}.tar.gz";
> -    sha256 = "0z01apwmvhvdldm372ww9pjfn45awkw3m90c0h4v0nj0ihmlysis";
> +    sha256 = "05w43jq3r97l3c8ggc745ai8m5l93p1b6q6cfp1zwzz6hl5kifiv";
>    };
>  
>    configurePhase = '' patchShebangs make.sh '';

make.sh seems to be just a tiny wrapper around `make`. We could easily get rid of it.
