From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamesdsp: init at 2.3
Date: Sun, 06 Feb 2022 19:15:44 +0000
Message-ID: <154158.rc800221699@nixpkgs.nixlore.dev>
In-Reply-To: <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev> <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158#discussion_r800221699
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    })
> +  ];
> +
> +  meta = with lib;{
> +    description = "An audio effect processor for PipeWire clients";
> +    homepage = "https://github.com/Audio4Linux/JDSP4Linux";
> +    license = licenses.gpl3Only;
> +    mantainer = with mantainers;[ pasqui23 ];

Are you even reading the suggestions?

```suggestion
    maintainer = with maintainers; [ pasqui23 ];
    platforms = ??? ;
```
