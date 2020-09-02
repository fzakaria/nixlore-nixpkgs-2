From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Wed, 02 Sep 2020 06:06:42 +0000
Message-ID: <96697.rc481761271@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r481761271
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xwayland.nix b/nixos/modules/services/x11/xwayland.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cfg = config.services.xwayland;
> +
> +in
> +
> +{
> +  options.services.xwayland = {
> +
> +    enable = mkEnableOption "Xwayland";

Add a (short) description of what it is/does. You can take a look at similar options from `man configuration.nix`.
