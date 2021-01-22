From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Fri, 22 Jan 2021 02:57:48 +0000
Message-ID: <109711.rc562356800@nixpkgs.nixlore.dev>
In-Reply-To: <109711.patch.951f41fd41bc@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.patch.951f41fd41bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r562356800
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -0,0 +1,378 @@
> [...]
> +  '';
> +
> +
> +in {
> +  options.services.bookstack = {
> +
> +    enable = mkEnableOption ''
> +      Enable BookStack.

The text her becomes redundant. Please see https://github.com/NixOS/nixpkgs/blob/046d24424ef32cca1227519f93f41b5ec8133f31/lib/options.nix#L97.
