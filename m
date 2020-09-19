From: "hongchangwu" <hongchangwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.nord: init at 0.3.0
Date: Sat, 19 Sep 2020 04:27:24 +0000
Message-ID: <98246.rc491267477@nixpkgs.nixlore.dev>
In-Reply-To: <98246.rc491266737@nixpkgs.nixlore.dev>
References: <98246@nixpkgs.nixlore.dev> <98246.rc491266737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98246#discussion_r491267477
X-GitHub-Login: hongchangwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -184,6 +184,17 @@ in rec {
> [...]
>  
> +  nord = mkDerivation {
> +    pluginName = "nord";
> +    version = "0.3.0";
> +    src = pkgs.fetchFromGitHub {
> +      owner = "arcticicestudio";
> +      repo = "nord-tmux";
> +      rev = "v0.3.0";

Makes sense, changed.
