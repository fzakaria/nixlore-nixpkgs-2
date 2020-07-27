From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pwntools + unicorn update
Date: Mon, 27 Jul 2020 08:56:06 +0000
Message-ID: <93927.rc460744480@nixpkgs.nixlore.dev>
In-Reply-To: <93927.rc460570796@nixpkgs.nixlore.dev>
References: <93927@nixpkgs.nixlore.dev> <93927.rc460570796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93927#discussion_r460744480
X-GitHub-Login: kristoff3r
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

You're right, that was much cleaner.
