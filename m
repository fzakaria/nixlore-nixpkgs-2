From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skktools: 1.3.3 -> 1.3.4
Date: Tue, 08 Sep 2020 10:42:45 +0000
Message-ID: <97424.rc484822386@nixpkgs.nixlore.dev>
In-Reply-To: <97424.patch.8b435d9e6f5a@nixpkgs.nixlore.dev>
References: <97424@nixpkgs.nixlore.dev> <97424.patch.8b435d9e6f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97424#discussion_r484822386
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/skk/skktools/default.nix b/pkgs/tools/inputmethods/skk/skktools/default.nix
> @@ -10,12 +10,12 @@
>  #   Probably, shall package the newer tools as skktools-extra in the future.
>  stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
