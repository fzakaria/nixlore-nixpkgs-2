From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuned: init at 2.16.0
Date: Mon, 15 Nov 2021 00:00:25 +0000
Message-ID: <145949.rc748935408@nixpkgs.nixlore.dev>
In-Reply-To: <145949.patch.8b6253aa19af@nixpkgs.nixlore.dev>
References: <145949@nixpkgs.nixlore.dev> <145949.patch.8b6253aa19af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145949#discussion_r748935408
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
> @@ -0,0 +1,17 @@
> [...]
> +  p = pkgs.tuned;
> +in
> +{
> +  options.services.tuned = {
> +    enable = lib.mkEnableOption "tuned, a performance tuning daemon";
> +  };
> +
> +  config = lib.mkif cfg.enable {

`systemd.tmpfiles.packages`?
