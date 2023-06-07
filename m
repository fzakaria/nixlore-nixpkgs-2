From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo-lang: init at 1.1.0
Date: Wed, 07 Jun 2023 14:04:48 +0000
Message-ID: <236447.rc1221660597@nixpkgs.nixlore.dev>
In-Reply-To: <236447.patch.2ef54182a394@nixpkgs.nixlore.dev>
References: <236447@nixpkgs.nixlore.dev> <236447.patch.2ef54182a394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236447#discussion_r1221660597
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cairo/default.nix b/pkgs/development/compilers/cairo/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, rustfmt
> +, rustPlatform
> +, fetchFromGitHub

```suggestion
, rustPlatform
, fetchFromGitHub
, rustfmt
```

> [Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)
