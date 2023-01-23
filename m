From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: 0.9.9 -> 0.9.21, xorgxrdp: 0.2.9 -> 0.9.19
Date: Mon, 23 Jan 2023 11:11:45 +0000
Message-ID: <209509.rc1083925465@nixpkgs.nixlore.dev>
In-Reply-To: <209509.patch.1c272b106b66@nixpkgs.nixlore.dev>
References: <209509@nixpkgs.nixlore.dev> <209509.patch.1c272b106b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209509#discussion_r1083925465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
> @@ -58,23 +60,23 @@ let
>        ./bootstrap
>      '';
>      dontDisableStatic = true;
> -    configureFlags = [ "--with-systemdsystemunitdir=/var/empty" "--enable-ipv6" "--enable-jpeg" "--enable-fuse" "--enable-rfxcodec" "--enable-opus" ];
> +    configureFlags = [ "--with-systemdsystemunitdir=/var/empty" "--enable-ipv6" "--enable-jpeg" "--enable-fuse" "--enable-rfxcodec" "--enable-opus" "--enable-pam-config=unix" ];

```suggestion
    configureFlags = [
      "--with-systemdsystemunitdir=/var/empty"
      "--enable-ipv6"
      "--enable-jpeg"
      "--enable-fuse"
      "--enable-rfxcodec"
      "--enable-opus"
      "--enable-pam-config=unix"
    ];
```
