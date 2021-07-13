From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Tue, 13 Jul 2021 23:22:11 +0000
Message-ID: <124315.rc669173068@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc669165489@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc669165489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r669173068
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -26,4 +26,16 @@
>  
>    # That extension is broken because of https://github.com/NixOS/nixpkgs/issues/118612
>    #"flypie@schneegans.github.com" = null;
> +
> +  # These are overrides for the manually packaged ones (some of which got deleted – as in: replaced with
> +  # some automatic packaging –, but we still need the "old" name for backwards compatibility).

I just added the extension slug as a comment to all of them. Most of the renames are really sensible and I'd like to keep them. A few could indeed be replaced by an alias, you decide if it should be done in this PR (or if it is even worth the effort).
