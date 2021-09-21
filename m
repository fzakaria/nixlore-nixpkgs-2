From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spot: Build an optimised binary, to drop CPU usage: 70% -> 10%
Date: Tue, 21 Sep 2021 01:13:15 +0000
Message-ID: <138412.rc712621672@nixpkgs.nixlore.dev>
In-Reply-To: <138412.patch.a72cf113d8d6@nixpkgs.nixlore.dev>
References: <138412@nixpkgs.nixlore.dev> <138412.patch.a72cf113d8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138412#discussion_r712621672
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spot/default.nix b/pkgs/applications/audio/spot/default.nix
> @@ -59,6 +59,9 @@ stdenv.mkDerivation rec {
>      libpulseaudio
>    ];
>  
> +  # Per https://github.com/xou816/spot/blob/2a591febcfa4b9690ea166097392d2a327cd0c60/README.md#L111 .

```suggestion
  # https://github.com/xou816/spot/issues/313
```
