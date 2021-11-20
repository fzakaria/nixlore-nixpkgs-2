From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 20 Nov 2021 19:50:43 +0000
Message-ID: <144306.rc753708127@nixpkgs.nixlore.dev>
In-Reply-To: <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev> <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r753708127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/findimagedupes/default.nix b/pkgs/development/perl-modules/findimagedupes/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  buildPhase = "
> +    pod2man findimagedupes > findimagedupes.1
> +  ";
> +
> +  installPhase = ''
> +    install -D -m 755 findimagedupes $out/bin/findimagedupes
> +    install -D -m 644 findimagedupes.1 $out/share/man/man1/findimagedupes.1

This can also be done with installManPage.
