From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Sun, 30 May 2021 08:14:05 +0000
Message-ID: <124315.rc642039189@nixpkgs.nixlore.dev>
In-Reply-To: <124315.patch.bffbf4617a1b@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.patch.bffbf4617a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r642039189
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -26,4 +26,42 @@
>  
>    # That extension is broken because of https://github.com/NixOS/nixpkgs/issues/118612
>    #"flypie@schneegans.github.com" = null;
> +
> +  # These are overrides for the manually packaged ones.
> +  "appindicatorsupport@rgcjonas.gmail.com" = "appindicator";

Maybe we could even use `passthru.extensionSlug` to make this even more consistent.
