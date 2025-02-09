From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefem: init at unstable-2023-02-27
Date: Sun, 09 Feb 2025 11:00:49 +0000
Message-ID: <214155.rc1948063864@nixpkgs.nixlore.dev>
In-Reply-To: <214155.rc1829514631@nixpkgs.nixlore.dev>
References: <214155@nixpkgs.nixlore.dev> <214155.rc1829514631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214155#discussion_r1948063864
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/freefem/3rdparty.nix b/pkgs/applications/science/physics/freefem/3rdparty.nix
> @@ -0,0 +1,227 @@
> [...]
> +    {
> +        name = "tetgen1.5.1-beta1.tar.gz";
> +        url = "http://www.tetgen.org/1.5/src/tetgen1.5.1-beta1.tar.gz";
> +        sha256 = "0wdnsmagrjv3pcw15z898zg4i9wk2z0x9cpvjlcgpry469s8cdjs";
> +    }
> +    {
> +        name = "mmg.zip";
> +        url = "https://github.com/prj-/mmg/archive/1e26c551fdb969b38da46389bb0d95a35eb70d9d.zip";

It's `https://github.com/MmgTools/mmg/archive/1e26c551fdb969b38da46389bb0d95a35eb70d9d.zip` now.
