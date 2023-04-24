From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nostr-rs-relay: init at 0.8.9
Date: Mon, 24 Apr 2023 14:37:21 +0000
Message-ID: <227946.rc1175385322@nixpkgs.nixlore.dev>
In-Reply-To: <227946@nixpkgs.nixlore.dev>
References: <227946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227946#discussion_r1175385322
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/nostr-rs-relay/default.nix b/pkgs/misc/nostr-rs-relay/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config # for openssl
> +    protobuf
> +  ];
> +  meta = with lib; {
> +    description = "Nostr relay written in Rust";
> +    homepage = "https://sr.ht/~gheartsfield/nostr-rs-relay/";

```suggestion
    homepage = "https://sr.ht/~gheartsfield/nostr-rs-relay/";
    changelog = "https://github.com/scsibug/nostr-rs-relay/releases/tag/${version}"
```
Adding a changelog would be better.
