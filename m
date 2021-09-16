From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: fix audio driver loading
Date: Thu, 16 Sep 2021 02:51:31 +0000
Message-ID: <136048.rc709712168@nixpkgs.nixlore.dev>
In-Reply-To: <136048.patch.52c035c1fed8@nixpkgs.nixlore.dev>
References: <136048@nixpkgs.nixlore.dev> <136048.patch.52c035c1fed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136048#discussion_r709712168
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -97,6 +97,7 @@ in stdenv.mkDerivation {
>      # Temporary workaround for broken build
>      # https://www.virtualbox.org/pipermail/vbox-dev/2021-July/015670.html
>      ./fix-configure-pkgconfig-qt.patch
> +    ./fix-audio-driver-loading.patch

```suggestion
    # https://github.com/NixOS/nixpkgs/issues/123851
    ./fix-audio-driver-loading.patch
```
