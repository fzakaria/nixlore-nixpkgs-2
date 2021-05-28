From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libadwaita: unstable-2021-05-01 -> 1.0.0-alpha.1
Date: Fri, 28 May 2021 12:50:22 +0000
Message-ID: <124752.rc641523231@nixpkgs.nixlore.dev>
In-Reply-To: <124752.patch.16817d94f338@nixpkgs.nixlore.dev>
References: <124752@nixpkgs.nixlore.dev> <124752.patch.16817d94f338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124752#discussion_r641523231
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
> @@ -2,35 +2,40 @@
> [...]
> +    sha256 = "1v52md62kaqykv8b6kxxbxwnbdzlda4ir7n5wh2iizadcailyw7p";
>    };
>  
>    nativeBuildInputs = [
>      docbook-xsl-nons
> +    gi-docgen
>      gtk-doc
> +    libxml2

Could you add a comment what is this used for?
