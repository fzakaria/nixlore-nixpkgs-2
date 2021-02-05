From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thinkfan: rewrite for 1.2 update
Date: Fri, 05 Feb 2021 17:42:29 +0000
Message-ID: <111624.rc571139658@nixpkgs.nixlore.dev>
In-Reply-To: <111624.patch.02b872310d6a@nixpkgs.nixlore.dev>
References: <111624@nixpkgs.nixlore.dev> <111624.patch.02b872310d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111624#discussion_r571139658
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thinkfan.nix b/nixos/modules/services/hardware/thinkfan.nix
> @@ -59,76 +90,77 @@ in {
> [...]
>          description = ''
> -          (LEVEL, LOW, HIGH)
> +          [LEVEL LOW HIGH]
> +
>            LEVEL is the fan level to use (0-7 with thinkpad_acpi).
>            LOW is the temperature at which to step down to the previous level.
>            HIGH is the temperature at which to step up to the next level.
>            All numbers are integers.

can you also mention what "level auto" does?
