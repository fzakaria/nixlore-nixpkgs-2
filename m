From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-eval-jobs: init at 0.0.1
Date: Sun, 10 Oct 2021 08:55:50 +0000
Message-ID: <141167.rc725604476@nixpkgs.nixlore.dev>
In-Reply-To: <141167.patch.eb0588f4b7cb@nixpkgs.nixlore.dev>
References: <141167@nixpkgs.nixlore.dev> <141167.patch.eb0588f4b7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141167#discussion_r725604476
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-eval-jobs/default.nix b/pkgs/tools/package-management/nix-eval-jobs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Hydra's builtin hydra-eval-jobs as a standalone";
> +    homepage = "https://github.com/nix-community/nix-eval-jobs";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ adisbladis mic92 ];
> +    platforms = lib.platforms.unix;

I also tested aarch64-darwin.
