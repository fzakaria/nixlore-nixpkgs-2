From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nostr-rs-relay: init at 0.8.9
Date: Mon, 01 May 2023 01:24:12 +0000
Message-ID: <227946.rc1181338841@nixpkgs.nixlore.dev>
In-Reply-To: <227946.patch.ab7fe9cbd5d8@nixpkgs.nixlore.dev>
References: <227946@nixpkgs.nixlore.dev> <227946.patch.ab7fe9cbd5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227946#discussion_r1181338841
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nostr-rs-relay/default.nix b/pkgs/servers/nostr-rs-relay/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, openssl
> +, pkg-config
> +, libiconv
> +, darwin
> +, protobuf
> +,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
}:

rustPlatform.buildRustPackage rec {
```
