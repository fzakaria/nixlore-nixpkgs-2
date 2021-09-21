From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: add optional withDiscordRPC
Date: Tue, 21 Sep 2021 18:44:18 +0000
Message-ID: <138765.rc713325106@nixpkgs.nixlore.dev>
In-Reply-To: <138765.patch.f8f4d8d1f026@nixpkgs.nixlore.dev>
References: <138765@nixpkgs.nixlore.dev> <138765.patch.f8f4d8d1f026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138765#discussion_r713325106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
> @@ -82,7 +83,7 @@ stdenv.mkDerivation rec {
>      pysdl2
>      requests
>      send2trash
> -  ];
> +  ] ++ lib.optional withDiscordRPC [ pypresence ];

```suggestion
  ] ++ lib.optional withDiscordRPC pypresence;
```
