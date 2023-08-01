From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/image: write `systemd-repart` output to `$out/repart-output.json`
Date: Tue, 01 Aug 2023 19:34:20 +0000
Message-ID: <246603.rc1281067287@nixpkgs.nixlore.dev>
In-Reply-To: <246603.rc1280993814@nixpkgs.nixlore.dev>
References: <246603@nixpkgs.nixlore.dev> <246603.rc1280993814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246603#discussion_r1281067287
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -195,7 +195,9 @@ in
>            --seed="${cfg.seed}" \
>            --definitions="$amendedRepartDefinitions" \
>            --split="${lib.boolToString cfg.split}" \
> -          image.raw
> +          --json=pretty \
> +          image.raw \
> +          >> output.json

Sure, done!
