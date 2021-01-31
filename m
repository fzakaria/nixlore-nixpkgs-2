From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hddtemp: add support for HDD/SSD temperature montoring
Date: Sun, 31 Jan 2021 11:33:26 +0000
Message-ID: <111383.rc567411984@nixpkgs.nixlore.dev>
In-Reply-To: <111383.patch.0630cc02cda1@nixpkgs.nixlore.dev>
References: <111383@nixpkgs.nixlore.dev> <111383.patch.0630cc02cda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111383#discussion_r567411984
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/sensor/hddtemp.nix b/nixos/modules/hardware/sensor/hddtemp.nix
> @@ -0,0 +1,81 @@
> [...]
> +{
> +  meta.maintainers = with lib.maintainers; [ peterhoeg ];
> +
> +  ###### interface
> +
> +  options = {
> +    hardware.sensor.hddtemp = {
> +      enable = mkOption {

You could also use `mkEnableOption` here.
