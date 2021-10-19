From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gnomeExtensions.system-monitor:_unstable-2021-0?= =?utf-8?q?6-19_=E2=86=92_unstable-2021-09-07,_support_GNOME_41?=
Date: Tue, 19 Oct 2021 13:13:04 +0000
Message-ID: <142156.rc731851502@nixpkgs.nixlore.dev>
In-Reply-To: <142156.patch.defa45a3bede@nixpkgs.nixlore.dev>
References: <142156@nixpkgs.nixlore.dev> <142156.patch.defa45a3bede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142156#discussion_r731851502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/system-monitor/default.nix b/pkgs/desktops/gnome/extensions/system-monitor/default.nix
> @@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
>        gtop_path = "${libgtop}/lib/girepository-1.0";
>        glib_net_path = "${glib-networking}/lib/girepository-1.0";
>      })
> +    # Support GNOME 41
> +    (fetchpatch {
> +      url = "https://github.com/paradoxxxzero/gnome-shell-system-monitor-applet/pull/718/commits/f4ebc29afa707326b977230329e634db169f55b1.patch";

```suggestion
      url = "https://github.com/paradoxxxzero/gnome-shell-system-monitor-applet/commit/f4ebc29afa707326b977230329e634db169f55b1.patch";
```
