From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hardware/hackrf: new module
Date: Fri, 31 Dec 2021 03:43:51 +0000
Message-ID: <152770.rc776918427@nixpkgs.nixlore.dev>
In-Reply-To: <152770.patch.ca0fbf9739e0@nixpkgs.nixlore.dev>
References: <152770@nixpkgs.nixlore.dev> <152770.patch.ca0fbf9739e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152770#discussion_r776918427
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/hackrf.nix b/nixos/modules/hardware/hackrf.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +let
> +  cfg = config.hardware.hackrf;
> +
> +in
> +{
> +  options.hardware.hackrf = {
> +    enable = lib.mkEnableOption ''

Please see definition of `mkEnableOption`.
