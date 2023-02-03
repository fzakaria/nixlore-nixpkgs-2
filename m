From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ndk: init at 2.12.6
Date: Fri, 03 Feb 2023 02:18:24 +0000
Message-ID: <214122.rc1095291045@nixpkgs.nixlore.dev>
In-Reply-To: <214122.patch.1db0a84b4cc0@nixpkgs.nixlore.dev>
References: <214122@nixpkgs.nixlore.dev> <214122.patch.1db0a84b4cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214122#discussion_r1095291045
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-ndk/default.nix b/pkgs/development/tools/rust/cargo-ndk/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pkg-config
> +, glibc
> +, darwin
> +}:
> +
> +let
> +  inherit (darwin.apple_sdk.frameworks) CoreServices Security;
> +in

```suggestion
```
