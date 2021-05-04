From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lightworks: 14.0.0 -> 2021.2
Date: Tue, 04 May 2021 07:39:15 +0000
Message-ID: <121663.rc625570333@nixpkgs.nixlore.dev>
In-Reply-To: <121663.patch.a9edf3b544ab@nixpkgs.nixlore.dev>
References: <121663@nixpkgs.nixlore.dev> <121663.patch.a9edf3b544ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121663#discussion_r625570333
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lightworks/default.nix b/pkgs/applications/video/lightworks/default.nix
> @@ -11,22 +11,25 @@ let
> [...]
>      libGLU
>      nvidia_cg_toolkit
>      zlib
>      openssl
> -    portaudio
> +    libuuid
> +    alsaLib
> +    libudev

```suggestion
    udev
```
