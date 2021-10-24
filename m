From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: devendor some packages
Date: Sun, 24 Oct 2021 14:03:51 +0000
Message-ID: <142700.rc735123758@nixpkgs.nixlore.dev>
In-Reply-To: <142700.patch.14c13a6a77e6@nixpkgs.nixlore.dev>
References: <142700@nixpkgs.nixlore.dev> <142700.patch.14c13a6a77e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142700#discussion_r735123758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -1,28 +1,48 @@
> [...]
> +    "-DENABLE_FFMPEG_AUDIO_DECODER=ON"
> +  ];
>  
>    preConfigure = ''
>      # Trick configure system.
>      sed -n 's,^ *path = \(.*\),\1,p' .gitmodules | while read path; do
> -      mkdir "$path/.git"
> +    mkdir "$path/.git"

```suggestion
      mkdir "$path/.git"
```
