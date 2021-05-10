From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.12 -> 0.0.16
Date: Mon, 10 May 2021 22:47:52 +0000
Message-ID: <122140.rc629731076@nixpkgs.nixlore.dev>
In-Reply-To: <122140.patch.f4b90cf6d0bf@nixpkgs.nixlore.dev>
References: <122140@nixpkgs.nixlore.dev> <122140.patch.f4b90cf6d0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122140#discussion_r629731076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
> @@ -32,23 +35,27 @@ mkDerivation {
> [...]
>  
>    nativeBuildInputs = [ cmake pkg-config git ];
>  
>    buildInputs = [
>      qtbase qtquickcontrols openal glew vulkan-headers vulkan-loader libpng ffmpeg
> -    libevdev python3
> -  ] ++ lib.optional pulseaudioSupport libpulseaudio
> +    libevdev curl /* wolfssl */ python3

```suggestion
    libevdev curl python3
```
