From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tpm2-tss: 2.3.2 -> 2.4.1
Date: Tue, 16 Jun 2020 11:52:51 +0000
Message-ID: <90595.rc440791322@nixpkgs.nixlore.dev>
In-Reply-To: <90595.patch.26e44ab10a3b@nixpkgs.nixlore.dev>
References: <90595@nixpkgs.nixlore.dev> <90595.patch.26e44ab10a3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90595#discussion_r440791322
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -1,35 +1,28 @@
> [...]
> -    (fetchpatch {
> -      url = "https://patch-diff.githubusercontent.com/raw/tpm2-software/tpm2-tss/pull/1585.patch";
> -      sha256 = "0ak3l588ahzv3yx1gfa4sa6p74lsffxzkr23ppznm34wvlcci86n";
> -    })
> -  ];
> -
>    nativeBuildInputs = [
>      doxygen perl pkgconfig

Nitpick: It would be nice not to use the alias but the actual package name:

```suggestion
    doxygen perl pkg-config
```
