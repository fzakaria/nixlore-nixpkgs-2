From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-icon-theme: 20210520 -> 20210826
Date: Sun, 12 Sep 2021 20:48:50 +0000
Message-ID: <137550.rc706905940@nixpkgs.nixlore.dev>
In-Reply-To: <137550.rc706877427@nixpkgs.nixlore.dev>
References: <137550@nixpkgs.nixlore.dev> <137550.rc706877427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137550#discussion_r706905940
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
> @@ -1,30 +1,19 @@
> [...]
>    nativeBuildInputs = [ gtk3 ];
>  
> -  buildInputs = [
> -    gnome-icon-theme
> -    gnome.adwaita-icon-theme
> -    hicolor-icon-theme
> -  ];
> +  propagatedBuildInputs = [ hicolor-icon-theme ];

Re-reading the definition of `propagatedBuildInputs` it appears that I have misunderstood the meaning behind it and thus I shall replace it with the old `buildInputs`.
