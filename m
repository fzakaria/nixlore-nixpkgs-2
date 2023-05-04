From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 04:12:01 +0000
Message-ID: <229770.rc1184523810@nixpkgs.nixlore.dev>
In-Reply-To: <229770.r1412256659@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.r1412256659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1184523810
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-package/default.nix b/pkgs/build-support/dart/build-dart-package/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +{ pubGetScript ? "dart pub get"
> +, compileScript ? "dart compile exe"
> +, nativeBuildInputs ? []
> +, dartFlags ? []
> +, dartPubGetFlags ? []
> +, dartCompileFlags ? []
> +, pubspecLockFile ? null
> +, vendorHash ? lib.fakeHash

```suggestion
, vendorHash ? lib.fakeSha256
```
