From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-daemon: init at 5.14.122
Date: Sun, 26 Feb 2023 02:08:25 +0000
Message-ID: <217806.rc1118006437@nixpkgs.nixlore.dev>
In-Reply-To: <217806.r1314600229@nixpkgs.nixlore.dev>
References: <217806@nixpkgs.nixlore.dev> <217806.r1314600229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217806#discussion_r1118006437
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/dde-daemon/0002-fix-PATH-when-was-launched-by-dbus.patch b/pkgs/desktops/deepin/go-package/dde-daemon/0002-fix-PATH-when-was-launched-by-dbus.patch
> @@ -0,0 +1,39 @@
> [...]
> +--- a/grub2/modify_manger.go
> ++++ b/grub2/modify_manger.go
> +@@ -21,7 +21,7 @@ const (
> + )
> +
> + func init() {
> +-	_ = os.Setenv("PATH", "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin")
> ++	_ = os.Setenv("PATH", "/run/current-system/sw/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin")

Same here.
