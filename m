From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nostr-rs-relay: init at 0.8.9
Date: Tue, 02 May 2023 13:21:48 +0000
Message-ID: <227946.rc1182539915@nixpkgs.nixlore.dev>
In-Reply-To: <227946.patch.ab7fe9cbd5d8@nixpkgs.nixlore.dev>
References: <227946@nixpkgs.nixlore.dev> <227946.patch.ab7fe9cbd5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227946#discussion_r1182539915
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nostr-rs-relay/default.nix b/pkgs/servers/nostr-rs-relay/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, fetchFromGitHub
> +, rustPlatform
> +, openssl
> +, pkg-config
> +, libiconv
> +, darwin
> +, protobuf
> +,

```suggestion
```
Except for this, it looks fine.
