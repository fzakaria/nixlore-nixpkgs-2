From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcftools: patch CVE-2019-5086 and CVE-2019-5087
Date: Wed, 29 Jun 2022 23:31:46 +0000
Message-ID: <179192.rc910488281@nixpkgs.nixlore.dev>
In-Reply-To: <179192.patch.576a97a0d057@nixpkgs.nixlore.dev>
References: <179192@nixpkgs.nixlore.dev> <179192.patch.576a97a0d057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179192#discussion_r910488281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/xcftools/default.nix b/pkgs/tools/graphics/xcftools/default.nix
> @@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/j-jorge/xcftools/pull/15.patch";
> +      sha256 = "sha256-a1Biv6viXzTSaLDzinOyu0HdDTUPsKITsdKu9B9Y8GE=";
> +    })
> +  ];
> +
>    patchPhase = ''

```suggestion
  postPatch = ''
```
