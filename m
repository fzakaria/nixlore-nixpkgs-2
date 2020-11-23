From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svt-av1: init at 0.8.6 // ffmpeg-full: enable svt-av1
Date: Mon, 23 Nov 2020 12:14:22 +0000
Message-ID: <104195.rc528660352@nixpkgs.nixlore.dev>
In-Reply-To: <104195.patch.c378a3370599@nixpkgs.nixlore.dev>
References: <104195@nixpkgs.nixlore.dev> <104195.patch.c378a3370599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104195#discussion_r528660352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -251,6 +252,12 @@ stdenv.mkDerivation rec {
>        sha256 = "sha256-dqpmpDFETTuWHWolMoLaubU4BeDEuQaBNA0wmzL1f8o=";
>        name = "fix_libsrt.patch";
>      })
> +    # Patch ffmpeg for svt-av1 until version 4.4
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/AOMediaCodec/SVT-AV1/v0.8.4/ffmpeg_plugin/0001-Add-ability-for-ffmpeg-to-run-svt-av1.patch";
> +      sha256 = "1p4g8skr5gjw5h1648j7qrks81zx49lrnx9g0p81qgnrvxc2wwx0";
> +      name = "enable_svt-av1.patch";

```suggestion
```
I think the upstream name is fine.
