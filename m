From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] react-native-debugger: fix rpath
Date: Mon, 21 Nov 2022 22:10:31 +0000
Message-ID: <193191.rc1028560514@nixpkgs.nixlore.dev>
In-Reply-To: <193191.patch.64a6249fc9fa@nixpkgs.nixlore.dev>
References: <193191@nixpkgs.nixlore.dev> <193191.patch.64a6249fc9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193191#discussion_r1028560514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/react-native-debugger/default.nix b/pkgs/development/tools/react-native-debugger/default.nix
> @@ -44,6 +48,7 @@ in stdenv.mkDerivation rec {
>      sha256 = "sha256-/uVXMVrVS7n4/mqz6IlKkk63hy67fn9KRjZ1wP5MHB0=";
>    };
>  
> +  buildInputs = [ makeWrapper ];
>    nativeBuildInputs = [ unzip ];

```suggestion
  nativeBuildInputs = [ makeWrapper unzip ];
```
