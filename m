From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oculante: fix wayland
Date: Tue, 02 May 2023 22:37:24 +0000
Message-ID: <229532.rc1183109548@nixpkgs.nixlore.dev>
In-Reply-To: <229532.patch.b8d9c8a7efab@nixpkgs.nixlore.dev>
References: <229532@nixpkgs.nixlore.dev> <229532.patch.b8d9c8a7efab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229532#discussion_r1183109548
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
> @@ -44,19 +46,23 @@ rustPlatform.buildRustPackage rec {
>    buildInputs = [
>      openssl
>      fontconfig
> -  ] ++ lib.optionals stdenv.isLinux [
> +   ] ++ lib.optionals stdenv.isLinux [

```suggestion
  ] ++ lib.optionals stdenv.isLinux [
```
