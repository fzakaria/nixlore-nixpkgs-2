From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-gtk-theme: init at 2021-06-23
Date: Thu, 24 Jun 2021 18:56:07 +0000
Message-ID: <127947.rc658205048@nixpkgs.nixlore.dev>
In-Reply-To: <127947.rc657755792@nixpkgs.nixlore.dev>
References: <127947@nixpkgs.nixlore.dev> <127947.rc657755792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127947#discussion_r658205048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/whitesur/default.nix b/pkgs/data/themes/whitesur/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "075fw57mv6zadq4dryn8bg2b3vq8inmisq18s758cv53pprxh9hw";
> +  };
> +
> +  nativeBuildInputs = [
> +    glib
> +    libxml2
> +    sassc
> +    sudo

I would prefer your suggestion instead of providing sudo here.
