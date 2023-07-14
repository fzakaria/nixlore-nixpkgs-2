From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Fri, 14 Jul 2023 22:05:26 +0000
Message-ID: <243027.rc1264207984@nixpkgs.nixlore.dev>
In-Reply-To: <243027.patch.0c38ea414063@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev> <243027.patch.0c38ea414063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#discussion_r1264207984
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nodehun/default.nix b/pkgs/development/tools/nodehun/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    owner = "Wulf";
> +    repo = "nodehun";
> +    rev = "03c9dcf1fcd965031a68553ccaf6487d1fe87f79";
> +    hash = "sha256-MoY95lSIQK1K4aIlMdPm93YxJuez9HYx2zlUhHvDao0=";
> +  };
> +
> +  patches = [
> +    ./update-nan.patch

Please add a comment explaining why this patch is required.
