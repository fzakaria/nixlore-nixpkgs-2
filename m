From: "kidd" <kidd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.extrakto: init at unstable-2021-02-17
Date: Sun, 04 Apr 2021 21:24:41 +0000
Message-ID: <113726.rc606855623@nixpkgs.nixlore.dev>
In-Reply-To: <113726.rc591133760@nixpkgs.nixlore.dev>
References: <113726@nixpkgs.nixlore.dev> <113726.rc591133760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113726#discussion_r606855623
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -145,6 +145,24 @@ in rec {
> [...]
> +      sha256 = "0as8f4l9cqlq0haw95sagv7n83r3m817prjpn4yc5bh8x75adl25";
> +    };
> +    dependencies = [ pkgs.fzf pkgs.python3 pkgs.xclip ];
> +    meta = {
> +      homepage = "https://github.com/laktak/extrakto";
> +      description = "Fuzzy find your text with fzf instead of selecting it by hand ";
> +      license = lib.licenses.mit;
> +      platforms = lib.platforms.unix;

done :)
