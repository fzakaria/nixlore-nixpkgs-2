From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Mon, 30 Oct 2023 13:46:37 +0000
Message-ID: <260902.rc1376251570@nixpkgs.nixlore.dev>
In-Reply-To: <260902@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1376251570
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    url =
> +      "http://downloads.sourceforge.net/sourceforge/${pname}/${pname}-${version}.tar.gz";
> +    hash = "sha256-0KVY6DyymlHZ2Wc27zn0tOVeQ6WJrRrsWUoEjKIvgWs=";
> +  };
> +
> +  patches = [
> +    #Prevents creation of /var directories on build
> +    ./Makefile.patch

It would be nice if this patch could be named according to the information in the comment, rather than having the comment there. Maybe `0001-prevent-building-to-var-directories.patch` or something alike?
