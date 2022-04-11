From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vr-video-player and openvr init
Date: Mon, 11 Apr 2022 23:38:00 +0000
Message-ID: <95627.rc847820872@nixpkgs.nixlore.dev>
In-Reply-To: <95627.patch.ffcc2d4ef3cf@nixpkgs.nixlore.dev>
References: <95627@nixpkgs.nixlore.dev> <95627.patch.ffcc2d4ef3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95627#discussion_r847820872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvr/default.nix b/pkgs/development/libraries/openvr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    (fetchpatch {
> +      name = "add-include-stdarg.h-to-strtools_public.cpp.patch";
> +      url = "https://github.com/ValveSoftware/openvr/pull/1542/commits/f9a141cc8c875ab820fa783a81255712296a75bb.patch";
> +      sha256 = "sha256-4oMGXdScte6O5/YEHdoLofjYG5Q8Rj6SJNfMwWg7x58=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
