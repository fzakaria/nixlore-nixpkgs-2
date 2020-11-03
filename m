From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Tue, 03 Nov 2020 22:34:09 +0000
Message-ID: <98299.rc516995059@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc516985428@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc516985428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r516995059
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14394,6 +14399,8 @@ in
>    libusb1 = callPackage ../development/libraries/libusb1 {
>      inherit (darwin) libobjc;
>      inherit (darwin.apple_sdk.frameworks) IOKit;
> +    # TODO: remote once `udev` is `systemdMinimal` everywhere.

```suggestion
    # TODO: remove once `udev` is `systemdMinimal` everywhere.
```
