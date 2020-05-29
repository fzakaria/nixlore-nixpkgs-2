From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-graph-card: init at v0.9.3; mini-media-player: init at v1.8.1
Date: Fri, 29 May 2020 06:35:37 +0000
Message-ID: <89136.rc432282622@nixpkgs.nixlore.dev>
In-Reply-To: <89136.patch.bd7e29b11fef@nixpkgs.nixlore.dev>
References: <89136@nixpkgs.nixlore.dev> <89136.patch.bd7e29b11fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89136#discussion_r432282622
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5209,6 +5209,10 @@ in
>  
>    minetime = callPackage ../applications/office/minetime { };
>  
> +  mini-graph-card = callPackage ../servers/home-assistant/lovelaceModules/mini-graph-card {};
> +
> +  mini-media-player = callPackage ../servers/home-assistant/lovelaceModules/mini-media-player {};

I would actually group packages like that into a common attribute set for better discoveribility, maybe hassCustomCards?
It could be similar to `vimPlugins` or `mpvScripts` or `passExtension`.
