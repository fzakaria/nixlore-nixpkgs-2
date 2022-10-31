From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pianobooster: 0.7.2b -> 1.0.0
Date: Mon, 31 Oct 2022 20:48:42 +0000
Message-ID: <197900.rc1009858652@nixpkgs.nixlore.dev>
In-Reply-To: <197900.patch.c82cea421124@nixpkgs.nixlore.dev>
References: <197900@nixpkgs.nixlore.dev> <197900.patch.c82cea421124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197900#discussion_r1009858652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianobooster/default.nix b/pkgs/applications/audio/pianobooster/default.nix
> @@ -1,29 +1,69 @@
> [...]
>      repo = "PianoBooster";
>      rev = "v${version}";
> -    sha256 = "03xcdnlpsij22ca3i6xj19yqzn3q2ch0d32r73v0c96nm04gvhjj";
> +    hash = "sha256-1WOlAm/HXSL6QK0Kd1mnFEZxxpMseTG+6WzgMNWt+RA=";
>    };
>  
> -  nativeBuildInputs = [ cmake pkg-config qttools wrapQtAppsHook ];
> +  prePatch = ''

```suggestion
  postPatch = ''
```
