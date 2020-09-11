From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fontmatrix:_0.6.0_=E2=86=92_0.6.0-qt5?=
Date: Fri, 11 Sep 2020 20:30:46 +0000
Message-ID: <97800.rc487275757@nixpkgs.nixlore.dev>
In-Reply-To: <97800.patch.c3677e5f642b@nixpkgs.nixlore.dev>
References: <97800@nixpkgs.nixlore.dev> <97800.patch.c3677e5f642b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97800#discussion_r487275757
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fontmatrix/default.nix b/pkgs/applications/graphics/fontmatrix/default.nix
> @@ -1,23 +1,29 @@
> [...]
>  
>    hardeningDisable = [ "format" ];
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      description = "Fontmatrix is a free/libre font explorer for Linux, Windows and Mac";
>      homepage = "https://github.com/fontmatrix/fontmatrix";
>      license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```
source: https://github.com/fontmatrix/fontmatrix/blob/master/src/activationwidget.cpp#L8
