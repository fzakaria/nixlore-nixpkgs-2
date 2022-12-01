From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readarr: init at 0.1.4.1596
Date: Thu, 01 Dec 2022 16:24:35 +0000
Message-ID: <203487.rc1037321896@nixpkgs.nixlore.dev>
In-Reply-To: <203487.rc1036999224@nixpkgs.nixlore.dev>
References: <203487@nixpkgs.nixlore.dev> <203487.rc1036999224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203487#discussion_r1037321896
X-GitHub-Login: jocelynthode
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

I've used: `sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];` for now.
