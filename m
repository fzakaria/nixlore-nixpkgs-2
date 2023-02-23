From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2.230124
Date: Thu, 23 Feb 2023 16:02:49 +0000
Message-ID: <217753.rc1115912531@nixpkgs.nixlore.dev>
In-Reply-To: <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
References: <217753@nixpkgs.nixlore.dev> <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217753#discussion_r1115912531
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/update.sh b/pkgs/development/tools/analysis/ida-free/update.sh
> @@ -0,0 +1,26 @@
> [...]
> +
> +set -e
> +
> +urls=(
> +  https://out7.hex-rays.com/files/idafree82_linux.run
> +  https://out7.hex-rays.com/files/idafree82_mac.app.zip
> +  https://out7.hex-rays.com/files/arm_idafree82_mac.app.zip
> +)

What about version bumps? Will we encounter a hash mismatch here if the upstream is updated?
