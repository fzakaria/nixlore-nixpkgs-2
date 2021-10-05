From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: add enableAllTerminfo option
Date: Tue, 05 Oct 2021 15:13:36 +0000
Message-ID: <140607.rc722344768@nixpkgs.nixlore.dev>
In-Reply-To: <140607.patch.a03b332b81d8@nixpkgs.nixlore.dev>
References: <140607@nixpkgs.nixlore.dev> <140607.patch.a03b332b81d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140607#discussion_r722344768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
> @@ -1,9 +1,31 @@
> [...]
>  
> +    environment.systemPackages = mkIf config.environment.enableAllTerminfo (map (x: x.terminfo) (with pkgs; [
> +      alacritty
> +      foot
> +      kitty
> +      rxvt_unicode
> +      termite
> +      wezterm

How do we plan to maintain this?
