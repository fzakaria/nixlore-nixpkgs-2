From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv2: 1.18.2 -> 1.18.10
Date: Sat, 18 Mar 2023 22:40:52 +0000
Message-ID: <220902.rc1141194212@nixpkgs.nixlore.dev>
In-Reply-To: <220902.rc1134667747@nixpkgs.nixlore.dev>
References: <220902@nixpkgs.nixlore.dev> <220902.rc1134667747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220902#discussion_r1141194212
X-GitHub-Login: trofi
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

Sounds good! Disabled plugins (and while at it tests and docs as they pull in various python libraries that did not like to cross-compile).
