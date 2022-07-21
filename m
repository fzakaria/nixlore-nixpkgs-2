From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mprime:_29.8b7_=E2=86=92_30.8b15?=
Date: Thu, 21 Jul 2022 13:59:51 +0000
Message-ID: <182316.rc926712287@nixpkgs.nixlore.dev>
In-Reply-To: <182316.patch.2c9c33f1360a@nixpkgs.nixlore.dev>
References: <182316@nixpkgs.nixlore.dev> <182316.patch.2c9c33f1360a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182316#discussion_r926712287
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mprime/default.nix b/pkgs/tools/misc/mprime/default.nix
> @@ -18,11 +18,11 @@ in
> [...]
>    pname = "mprime";
> -  version = "29.8b7";
> +  version = "30.8b15";
>  
>    src = fetchurl {
>      url = "https://www.mersenne.org/ftp_root/gimps/p95v${lib.replaceStrings ["."] [""] version}.source.zip";
> -    sha256 = "0x5dk2dcppfnq17n79297lmn6p56rd66cbwrh1ds4l8r4hmwsjaj";
> +    sha256 = "sha256-CNYorZStHV0aESGX9LfLZ4oD5PFR2UOFLN1MiLaKw58=";

```suggestion
    hash = "sha256-CNYorZStHV0aESGX9LfLZ4oD5PFR2UOFLN1MiLaKw58=";
```
