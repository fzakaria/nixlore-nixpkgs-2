From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] openssl: fix bin installation for static builds
Date: Tue, 20 Apr 2021 21:00:41 +0000
Message-ID: <119825.rc617028770@nixpkgs.nixlore.dev>
In-Reply-To: <119825.patch.3c4d5ae43d25@nixpkgs.nixlore.dev>
References: <119825@nixpkgs.nixlore.dev> <119825.patch.3c4d5ae43d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119825#discussion_r617028770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -140,7 +138,8 @@ let
>        substituteInPlace $out/bin/c_rehash --replace ${buildPackages.perl}/bin/perl "/usr/bin/env perl"
>      '' +
>      ''

```suggestion
    '' + ''
```
