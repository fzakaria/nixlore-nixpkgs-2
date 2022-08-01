From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.0 -> 5.7.2
Date: Mon, 01 Aug 2022 22:35:59 +0000
Message-ID: <184625.rc934969787@nixpkgs.nixlore.dev>
In-Reply-To: <184625.patch.cf885915b321@nixpkgs.nixlore.dev>
References: <184625@nixpkgs.nixlore.dev> <184625.patch.cf885915b321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184625#discussion_r934969787
X-GitHub-Login: winterqt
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

Can you re-add this? It's not a bad thing to have one even if r-ryantm doesn't need it. (It works better with one, actually.)
