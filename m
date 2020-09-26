From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Sat, 26 Sep 2020 21:21:48 +0000
Message-ID: <98299.rc495496855@nixpkgs.nixlore.dev>
In-Reply-To: <98299@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495496855
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-homed.nix b/nixos/modules/system/boot/systemd-homed.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  cfg = config.systemd.homed;
> +in {
> +  options = {
> +    systemd.homed = {
> +      enable = mkEnableOption "Enable homed";
> +
> +      DefaultStorage = mkOption {

```suggestion
      defaultStorage = mkOption {
```

IMHO this would be more consistent with other nixpkgs options.
