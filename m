From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: 6.0.0 -> 6.1.0
Date: Tue, 07 Mar 2023 16:58:20 +0000
Message-ID: <220005.rc1128220196@nixpkgs.nixlore.dev>
In-Reply-To: <220005.patch.a7a1df5e6081@nixpkgs.nixlore.dev>
References: <220005@nixpkgs.nixlore.dev> <220005.patch.a7a1df5e6081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220005#discussion_r1128220196
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -54,7 +54,7 @@ let
>      LIBTOOL = lib.optionalString stdenv.isDarwin "${cctools}/bin/libtool";
>  
>      fetchAttrs = {
> -      sha256 = "sha256-pST4R45mWC5j0ngkkRe+hmostaMploW0+BN3WKPt0t0=";
> +      sha256 = lib.fakeHash;

```suggestion
      sha256 = "sha256-9i0ExaIeNz7+ddNAoU2ak8JY7lI2aY6eBDiPzJYuJUk=";
```
