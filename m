From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komikku: add infinitivewitch as maintainer
Date: Sun, 19 Mar 2023 14:27:57 +0000
Message-ID: <221923.rc1141375530@nixpkgs.nixlore.dev>
In-Reply-To: <221923.rc1141325277@nixpkgs.nixlore.dev>
References: <221923@nixpkgs.nixlore.dev> <221923.rc1141325277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221923#discussion_r1141375530
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
> @@ -89,6 +89,7 @@ python3.pkgs.buildPythonApplication rec {
>      description = "Manga reader for GNOME";
>      homepage = "https://valos.gitlab.io/Komikku/";
>      license = licenses.gpl3Plus;
> +    platforms = platforms.linux;

Done! @AndersonTorres, thank you for the review and for clarifying the `meta.platforms` attribute, I had no idea it was handled automatically in this case. :wink:
