From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Mon, 22 Mar 2021 05:29:42 +0000
Message-ID: <115270.rc598433747@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc597310682@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc597310682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r598433747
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

I'll resolve this gpl3 thread now and as for re-review again
