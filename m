From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Tue, 27 Apr 2021 17:28:54 +0000
Message-ID: <117081.rc621438708@nixpkgs.nixlore.dev>
In-Reply-To: <117081.rc620950188@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev> <117081.rc620950188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#discussion_r621438708
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -1,32 +1,58 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustc
> +    cargo
> +    vala
> +    gobject-introspection
> +  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
> +    ApplicationServices

Bad luck, another issue: https://hydra.nixos.org/build/142180721/nixlog/1/tail

It's hard to do this without some access to a darwin machine
