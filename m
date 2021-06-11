From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] whitesur-icon-theme: init at 2021-05-20
Date: Fri, 11 Jun 2021 18:22:49 +0000
Message-ID: <126491.rc650186425@nixpkgs.nixlore.dev>
In-Reply-To: <126491.rc649435573@nixpkgs.nixlore.dev>
References: <126491@nixpkgs.nixlore.dev> <126491.rc649435573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126491#discussion_r650186425
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    mkdir -p $out/share/icons/WhiteSur-dark/status
> +    cp -r ./{COPYING,AUTHORS}                                                   $out/share/icons/WhiteSur-dark
> +    cp -r src/index.theme                                                       $out/share/icons/WhiteSur-dark
> +    cp -r src/{actions,animations,apps,categories,devices,emblems,mimes,places} $out/share/icons/WhiteSur-dark
> +    cp -r src/status/{16,22,24,32,symbolic}                                     $out/share/icons/WhiteSur-dark/status
> +    cp -r links/{actions,apps,categories,devices,emblems,mimes,places,status}   $out/share/icons/WhiteSur-dark
> +
> +    # Change icon color for dark theme

Re-configured to output two themes (default + dark) instead of one dark theme.
