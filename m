From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmartcols: init at v2.36.1
Date: Mon, 21 Dec 2020 18:48:46 +0000
Message-ID: <107207.rc546870833@nixpkgs.nixlore.dev>
In-Reply-To: <107207.patch.95c123d18318@nixpkgs.nixlore.dev>
References: <107207@nixpkgs.nixlore.dev> <107207.patch.95c123d18318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107207#discussion_r546870833
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsmartcols/default.nix b/pkgs/development/libraries/libsmartcols/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  configureFlags = ["--disable-all-programs" "--enable-libsmartcols"];
> +
> +  buildPhase = ''
> +    make libsmartcols.la
> +  '';
> +
> +  installTargets = [ "install-am" "install-pkgconfigDATA"];

```suggestion
  installTargets = [ "install-am" "install-pkgconfigDATA" ];
```

This should be consistent with above.
