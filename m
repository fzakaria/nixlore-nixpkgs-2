From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: move /tmp options under boot.tmp
Date: Mon, 20 Mar 2023 16:27:37 +0000
Message-ID: <204534.rc1142393663@nixpkgs.nixlore.dev>
In-Reply-To: <204534.rc1141803595@nixpkgs.nixlore.dev>
References: <204534@nixpkgs.nixlore.dev> <204534.rc1141803595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204534#discussion_r1142393663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -3,62 +3,62 @@
> [...]
> -         Whether to mount a tmpfs on {file}`/tmp` during boot.
> -      '';
> +      useTmpfs = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''
> +           Whether to mount a tmpfs on {file}`/tmp` during boot.
> +        '';

Thanks! I based my change on this.
