From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: unstable-2020-12-29 -> unstable-2021-10-01
Date: Mon, 04 Oct 2021 11:47:25 +0000
Message-ID: <140435.rc721285586@nixpkgs.nixlore.dev>
In-Reply-To: <140435.patch.ba0377ff1aae@nixpkgs.nixlore.dev>
References: <140435@nixpkgs.nixlore.dev> <140435.patch.ba0377ff1aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140435#discussion_r721285586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
> @@ -1,33 +1,88 @@
> [...]
> +    SDL2
> +    qtbase
> +    gtk3
> +    libevdev
> +    sndio
> +    mesa
> +    curl.dev
> +    libpulseaudio.dev

```suggestion
    curl
    libpulseaudio
```
