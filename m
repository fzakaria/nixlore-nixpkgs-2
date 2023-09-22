From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librespot: Set ALSA_PLUGIN_DIR
Date: Fri, 22 Sep 2023 08:17:51 +0000
Message-ID: <256622.rc1334052423@nixpkgs.nixlore.dev>
In-Reply-To: <256622.patch.6baeb351fa74@nixpkgs.nixlore.dev>
References: <256622@nixpkgs.nixlore.dev> <256622.patch.6baeb351fa74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256622#discussion_r1334052423
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
> @@ -1,11 +1,13 @@
>  { lib
>  , rustPlatform
>  , fetchFromGitHub
> +, makeWrapper
>  , pkg-config
>  , stdenv
>  , openssl
>  , withALSA ? true

```suggestion
, withALSA ? stdenv.isLinux
```
