From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamesdsp: init at 2.3
Date: Tue, 08 Feb 2022 01:41:08 +0000
Message-ID: <154158.rc801199772@nixpkgs.nixlore.dev>
In-Reply-To: <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev> <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158#discussion_r801199772
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    })
> +  ];
> +
> +  meta = with lib;{
> +    description = "An audio effect processor for PipeWire clients";
> +    homepage = "https://github.com/Audio4Linux/JDSP4Linux";
> +    license = licenses.gpl3Only;
> +    maintainer = with maintainer;[ pasqui23 ];

Another day, another typo to make ofborg sad.

```suggestion
    maintainers = with maintainers; [ pasqui23 ];
```
