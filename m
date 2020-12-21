From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmartcols: init at v2.36.1
Date: Mon, 21 Dec 2020 18:52:29 +0000
Message-ID: <107207.rc546872480@nixpkgs.nixlore.dev>
In-Reply-To: <107207.rc546870027@nixpkgs.nixlore.dev>
References: <107207@nixpkgs.nixlore.dev> <107207.rc546870027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107207#discussion_r546872480
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsmartcols/default.nix b/pkgs/development/libraries/libsmartcols/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildPhase = ''
> +    make libsmartcols.la
> +  '';
> +
> +  installTargets = [ "install-am" "install-pkgconfigDATA"];
> +
> +  meta = {
> +    description = "libsmartcols - pretty output for everyone";

ah, I took it from  the authors blog post introducing it. But That is an easy change :)
