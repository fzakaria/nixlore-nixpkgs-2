From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devdocs-desktop: init at 0.7.1
Date: Wed, 17 Jun 2020 10:14:26 +0000
Message-ID: <90660.rc441438453@nixpkgs.nixlore.dev>
In-Reply-To: <90660.patch.99234d95efc2@nixpkgs.nixlore.dev>
References: <90660@nixpkgs.nixlore.dev> <90660.patch.99234d95efc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90660#discussion_r441438453
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/devdocs-desktop/default.nix b/pkgs/applications/misc/devdocs-desktop/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A full-featured desktop app for DevDocs.io";
> +    longDescription = ''
> +      DevDocs.io combines multiple API documentations in a fast, organized, and searchable interface. This is an unofficial desktop app for it.
> +    '';
> +    homepage = "https://devdocs.egoist.sh";

got an error on this url ?
