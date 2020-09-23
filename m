From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fdkaac:_1.0.0_=E2=86=92_v1.0.1?=
Date: Wed, 23 Sep 2020 06:29:45 +0000
Message-ID: <98399.rc493227642@nixpkgs.nixlore.dev>
In-Reply-To: <98399.patch.c20c46196787@nixpkgs.nixlore.dev>
References: <98399@nixpkgs.nixlore.dev> <98399.patch.c20c46196787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98399#discussion_r493227642
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fdkaac/default.nix b/pkgs/applications/audio/fdkaac/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "fdkaac";
> -  version = "1.0.0";
> +  version = "v1.0.1";

In these cases, just use `1.0.1` as the version:

```suggestion
  version = "1.0.1";
```

And change `rev` below to:

```
    rev = "v${version}";
```
