From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Mon, 22 Mar 2021 05:18:48 +0000
Message-ID: <115270.rc598430569@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc597310682@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc597310682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r598430569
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

Interesting and thanks! 
Now while you show it, this is quite clear and now the commit should have the that gpl3Plus license in there, too.
I tried to search (ddg, nixos discourse) about the lpg3-licenses but had difficulties finding anything relevant. (Maybe I used wrong search phrase. And now I don't remember if I looked at the nixpkgs-manual.)
