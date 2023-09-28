From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] deepin desktop environment: v20 -> v23Beta
Date: Thu, 28 Sep 2023 11:20:33 +0000
Message-ID: <257400.rc1339967660@nixpkgs.nixlore.dev>
In-Reply-To: <257400.patch.8e91f7c70d8a@nixpkgs.nixlore.dev>
References: <257400@nixpkgs.nixlore.dev> <257400.patch.8e91f7c70d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257400#discussion_r1339967660
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/dde-daemon/default.nix b/pkgs/desktops/deepin/go-package/dde-daemon/default.nix
> @@ -32,61 +28,56 @@
> [...]
> -      inherit dbus;
> +      src = ./0002-fix-custom-wallpapers-path.diff;
> +      inherit coreutils;
>      })
>      (substituteAll {
> -      src = ./0005-fix-custom-wallpapers-path.diff;
> -      inherit coreutils;
> +      src = ./0003-aviod-use-hardcode-path.diff;

```suggestion
      src = ./0003-avoid-use-hardcode-path.diff;
```

Typo.
