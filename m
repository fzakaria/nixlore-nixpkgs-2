From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Sat, 20 Mar 2021 19:43:19 +0000
Message-ID: <115270.rc598151685@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc597310682@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc597310682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r598151685
X-GitHub-Login: SuperSandro2000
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

gpl3 is deprecated and eventually all those packages should be converted :) so we try to not add any new anymore.

According to their license text you can use any later version https://github.com/artoh/kitupiikki/blob/master/LICENSE#L7 so it is gpl3Plus.
