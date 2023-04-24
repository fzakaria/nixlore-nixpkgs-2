From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nostr-rs-relay: init at 0.8.9
Date: Mon, 24 Apr 2023 14:28:25 +0000
Message-ID: <227946.rc1175372533@nixpkgs.nixlore.dev>
In-Reply-To: <227946@nixpkgs.nixlore.dev>
References: <227946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227946#discussion_r1175372533
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/nostr-rs-relay/default.nix b/pkgs/misc/nostr-rs-relay/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nostr-rs-relay";
> +  version = "0.8.8";
> +  src = fetchFromGitHub {
> +    owner = "scsibug";
> +    repo = "nostr-rs-relay";
> +    rev = version;
> +    sha256 = "sha256-gWYBpT5GYS5W7hCLV79UGYO/1H9KXfKd3mo+Nz+y2lA=";

```suggestion
    hash = "sha256-gWYBpT5GYS5W7hCLV79UGYO/1H9KXfKd3mo+Nz+y2lA=";
```
SRI hash is appropriate.
