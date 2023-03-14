From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv2: 1.18.2 -> 1.18.10
Date: Tue, 14 Mar 2023 12:30:53 +0000
Message-ID: <220902.rc1135469258@nixpkgs.nixlore.dev>
In-Reply-To: <220902.rc1134667747@nixpkgs.nixlore.dev>
References: <220902@nixpkgs.nixlore.dev> <220902.rc1134667747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220902#discussion_r1135469258
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
> @@ -1,45 +1,73 @@
> [...]
> +      rdflib
> +    ]))
> +    serd
> +    sord
>    ];
>  
>    buildInputs = [
> +    gtk2

Maybe just disable plug-ins https://gitlab.com/lv2/lv2/-/issues/57#note_1096060029
