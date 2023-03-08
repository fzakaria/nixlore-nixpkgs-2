From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Wed, 08 Mar 2023 11:30:11 +0000
Message-ID: <203433.rc1129290700@nixpkgs.nixlore.dev>
In-Reply-To: <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1129290700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  outputs = [ "out" "doc" ];
> +
> +  installPhase = ''
> +    install -D -m0444 mime.types $out/etc/mime.types
> +    install -D -m0444 debian/bug-presubj $doc/share/doc/media-types/presubj
> +    install -D -m0444 debian/changelog $doc/share/doc/media-types/changelog
> +    install -D -m0444 debian/copyright $doc/share/doc/media-types/copyright

Sure, why not but normally we don't care to much about those files.
