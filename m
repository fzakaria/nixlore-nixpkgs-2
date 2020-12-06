From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinc: rfc42 and tests
Date: Sun, 06 Dec 2020 15:39:52 +0000
Message-ID: <106073.rc537063783@nixpkgs.nixlore.dev>
In-Reply-To: <106073.patch.499e366d7b71@nixpkgs.nixlore.dev>
References: <106073@nixpkgs.nixlore.dev> <106073.patch.499e366d7b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106073#discussion_r537063783
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -69,6 +213,40 @@ in
> [...]
> +                    publicKey = "...";
> +                    settings = {
> +                      Ed25519PublicKey = "...";
> +                    };
> +                  };
> +                  host2 = {
> +                    subnets = [ { address = "10.0.1.0"; prefixLength = 24; weight = 2; } ];
> +                    publicKey = "...";

```suggestion
                    rsaPublicKey = "...";
```
