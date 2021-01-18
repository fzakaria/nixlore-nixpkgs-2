From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Mon, 18 Jan 2021 18:57:30 +0000
Message-ID: <109585.rc559750647@nixpkgs.nixlore.dev>
In-Reply-To: <109585.rc559066595@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev> <109585.rc559066595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#discussion_r559750647
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/gruvbox-dark-gtk/default.nix b/pkgs/data/themes/gruvbox-dark-gtk/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/themes/
> +    cp -r ${src} $out/share/themes/${pname}
> +  '';
> +
> +  meta = with stdenv.lib; {

Is there any particular reason this method is preferred? They seem equivalent to me, but I might be missing something
