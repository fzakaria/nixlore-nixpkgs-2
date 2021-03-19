From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Fri, 19 Mar 2021 18:10:35 +0000
Message-ID: <115270.rc597883605@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc597310682@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc597310682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r597883605
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cp $src/kitsas.desktop $out/share
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/artoh/kitupiikki";
> +    description = "An accounting tool suitable for Finnish assocications and small business";
> +    maintainers = with maintainers; [ gspia ];
> +    license = licenses.gpl3;

I think it is gpl3 only - but I'm not a lawer and probably won't recognize easily the difference between licenses.
The nix repos seem to have over 2600 gpl3, about 100 gpl3 only's and a bit over 800 gpl3 plus licensed packages.
Is this important distinction?
