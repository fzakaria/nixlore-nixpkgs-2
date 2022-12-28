From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: add darwin support
Date: Wed, 28 Dec 2022 12:44:41 +0000
Message-ID: <208061.rc1058323836@nixpkgs.nixlore.dev>
In-Reply-To: <208061.patch.cfe303f7a4e7@nixpkgs.nixlore.dev>
References: <208061@nixpkgs.nixlore.dev> <208061.patch.cfe303f7a4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208061#discussion_r1058323836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/bsnes/ares/default.nix b/pkgs/applications/emulators/bsnes/ares/default.nix
> @@ -15,6 +16,8 @@
>  , libpulseaudio
>  , openal
>  , udev
> +, Cocoa
> +, OpenAL
>  }:

```suggestion
}:
let
  inherit (darwin.apple_sdk_11_0.frameworks) Cocoa OpenAL;
in
```
