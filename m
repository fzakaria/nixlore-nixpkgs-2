From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.8.2 -> 0.9.0
Date: Tue, 26 Jul 2022 12:48:24 +0000
Message-ID: <182947.rc929922241@nixpkgs.nixlore.dev>
In-Reply-To: <182947.patch.1a322c85b75c@nixpkgs.nixlore.dev>
References: <182947@nixpkgs.nixlore.dev> <182947.patch.1a322c85b75c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182947#discussion_r929922241
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
> @@ -32,6 +33,7 @@ rustPlatform.buildRustPackage rec {
>      libssh
>      openssl
>    ] ++ lib.optional stdenv.isDarwin [
> +    Cocoa

```suggestion
    Cocoa
    AppKit
```
