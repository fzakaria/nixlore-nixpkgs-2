From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readarr: init at 0.1.4.1596
Date: Thu, 01 Dec 2022 15:47:35 +0000
Message-ID: <203487.rc1037280681@nixpkgs.nixlore.dev>
In-Reply-To: <203487.rc1036999224@nixpkgs.nixlore.dev>
References: <203487@nixpkgs.nixlore.dev> <203487.rc1036999224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203487#discussion_r1037280681
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/readarr/default.nix b/pkgs/servers/readarr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    updateScript = ./update.sh;
> +    tests.smoke-test = nixosTests.readarr;
> +  };
> +
> +  meta = with lib; {
> +    description = "A Usenet/BitTorrent ebook downloader";
> +    homepage = "https://readarr.com";
> +    license = licenses.gpl3;

If you figure out source provenance for this one, I can look at the others.
