From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.dracula: init at unstable-2020-12-2
Date: Tue, 01 Dec 2020 18:21:00 +0000
Message-ID: <104652.rc533625810@nixpkgs.nixlore.dev>
In-Reply-To: <104652.patch.4a636081ec9a@nixpkgs.nixlore.dev>
References: <104652@nixpkgs.nixlore.dev> <104652.patch.4a636081ec9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104652#discussion_r533625810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -127,6 +127,24 @@ in rec {
> [...]
>  
> +  dracula = mkDerivation rec {
> +    pluginName = "dracula";
> +    version = "1.0.1";
> +    src = fetchFromGitHub {
> +      owner = "dracula";
> +      repo = "tmux";
> +      rev = "cb1d420a6267c600a8ef0e7a3c00e2474b30ae99";

But this will. Please either tag the releases in your repo or switch the version to ``unstable-year-month-date``.
