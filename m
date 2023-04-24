From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nostr-rs-relay: init at 0.8.9
Date: Mon, 24 Apr 2023 14:28:01 +0000
Message-ID: <227946.rc1175371964@nixpkgs.nixlore.dev>
In-Reply-To: <227946@nixpkgs.nixlore.dev>
References: <227946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227946#discussion_r1175371964
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/nostr-rs-relay/default.nix b/pkgs/misc/nostr-rs-relay/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  rustPlatform,
> +  openssl,
> +  pkg-config,
> +  libiconv,
> +  darwin,
> +  protobuf,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, rustPlatform
, openssl
, pkg-config
, libiconv
, darwin
, protobuf
}:

rustPlatform.buildRustPackage rec {
```
