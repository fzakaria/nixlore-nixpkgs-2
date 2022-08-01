From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.0 -> 5.7.2
Date: Mon, 01 Aug 2022 22:53:16 +0000
Message-ID: <184625.rc934977305@nixpkgs.nixlore.dev>
In-Reply-To: <184625.rc934969787@nixpkgs.nixlore.dev>
References: <184625@nixpkgs.nixlore.dev> <184625.rc934969787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184625#discussion_r934977305
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -1,61 +1,65 @@
> [...]
> +    install -m644 -Dt $out/share/metainfo $src/src/org.radare.iaito.appdata.xml
>  
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script {
> -    attrPath = pname;
> -  };

r-ryantm and `nix-update` both work fine without it for other packages I maintain. I don't think that there's a real need to keep it here.
