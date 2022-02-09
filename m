From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: init at 0.6.0
Date: Wed, 09 Feb 2022 09:03:18 +0000
Message-ID: <158741.rc802416292@nixpkgs.nixlore.dev>
In-Reply-To: <158741.patch.28486b2af825@nixpkgs.nixlore.dev>
References: <158741@nixpkgs.nixlore.dev> <158741.patch.28486b2af825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158741#discussion_r802416292
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoSha256 = "sha256-eKJxRcC43D8qVLORer34tlmsWhELTbcJbZLyf0MB618=";
> +
> +  meta = {
> +    description = "S3-compatible object store for small self-hosted geo-distributed deployments";
> +    homepage = "https://garagehq.deuxfleurs.fr";
> +    license = lib.licenses.agpl3;
> +    maintainers = with lib.maintainers; [ nickcao ];

You may add me as co-maintainer.
