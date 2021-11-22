From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: build html and plain text documentation
Date: Mon, 22 Nov 2021 15:31:23 +0000
Message-ID: <136042.rc754389938@nixpkgs.nixlore.dev>
In-Reply-To: <136042.patch.3dd0e7916637@nixpkgs.nixlore.dev>
References: <136042@nixpkgs.nixlore.dev> <136042.patch.3dd0e7916637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136042#discussion_r754389938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gnum4/doc.nix b/pkgs/development/tools/misc/gnum4/doc.nix
> @@ -0,0 +1,20 @@
> [...]
> +    makeinfo --plaintext --no-split doc/m4.texi > m4.txt
> +  '';
> +  installPhase = ''
> +    mkdir $out
> +    mkdir -p {$txt,$html}/share/doc/m4
> +    cp ./m4.html $html/share/doc/m4
> +    cp ./m4.txt $txt/share/doc/m4
> +  '';

Missing meta
