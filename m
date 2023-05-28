From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 8.0.7 -> 9.0.2
Date: Sun, 28 May 2023 10:14:39 +0000
Message-ID: <223575.rc1208492432@nixpkgs.nixlore.dev>
In-Reply-To: <223575.patch.a28d962e11d3@nixpkgs.nixlore.dev>
References: <223575@nixpkgs.nixlore.dev> <223575.patch.a28d962e11d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223575#discussion_r1208492432
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -1,23 +1,42 @@
> [...]
> -  nativeBuildInputs = [ pkg-config cmake ];
> -  buildInputs = [ qtbase qttools seafile-shared jansson libsearpc ]
> -    ++ lib.optional withShibboleth qtwebengine;
> +  nativeBuildInputs = [
> +    libuuid
> +    pkg-config
> +    cmake
> +  ];

```suggestion
    wrapQtAppsHook
  ];
```
