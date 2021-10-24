From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: 2021-10-01 -> 2021-10-19
Date: Sun, 24 Oct 2021 14:40:51 +0000
Message-ID: <142741.rc735128554@nixpkgs.nixlore.dev>
In-Reply-To: <142741.patch.b1087f987423@nixpkgs.nixlore.dev>
References: <142741@nixpkgs.nixlore.dev> <142741.patch.b1087f987423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142741#discussion_r735128554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
> @@ -12,19 +12,21 @@
>  , gtk3
>  , libevdev
>  , curl
> -, libpulseaudio
> +, libpulseaudio ? null
>  , sndio
>  , mesa
> +, vulkan-loader ? null

```suggestion
, vulkan-loader
```
