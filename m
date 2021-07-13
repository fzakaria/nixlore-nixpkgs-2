From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: Fix numpy==1.20 support
Date: Tue, 13 Jul 2021 21:59:57 +0000
Message-ID: <130022.rc669138877@nixpkgs.nixlore.dev>
In-Reply-To: <130022.patch.fe76d162e2ab@nixpkgs.nixlore.dev>
References: <130022@nixpkgs.nixlore.dev> <130022.patch.fe76d162e2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130022#discussion_r669138877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -335,7 +337,7 @@ let
>        description = "Computation using data flow graphs for scalable machine learning";
>        homepage = "http://tensorflow.org";

```suggestion
      homepage = "https://tensorflow.org";
```
