From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nqc: init at 3.1.r6
Date: Sat, 15 Oct 2022 11:09:34 +0000
Message-ID: <196026.rc996291109@nixpkgs.nixlore.dev>
In-Reply-To: <196026.patch.adc5c77dc999@nixpkgs.nixlore.dev>
References: <196026@nixpkgs.nixlore.dev> <196026.patch.adc5c77dc999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196026#discussion_r996291109
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nqc/default.nix b/pkgs/development/compilers/nqc/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-v9XmVPY5r3pYjP3vTSK9Xvz/9UexClbOvr3ljvK/52Y=";
> +  };
> +
> +  sourceRoot = ".";
> +
> +  patches = [
> +    ./nqc-unistd.patch
> +    (fetchurl {

```suggestion
    (fetchpatch {
```
