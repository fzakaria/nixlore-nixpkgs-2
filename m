From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firewalk: init at 5.0
Date: Wed, 11 Oct 2023 06:00:26 +0000
Message-ID: <260356.rc1354138828@nixpkgs.nixlore.dev>
In-Reply-To: <260356.patch.bbfc4cac09d7@nixpkgs.nixlore.dev>
References: <260356@nixpkgs.nixlore.dev> <260356.patch.bbfc4cac09d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260356#discussion_r1354138828
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalk/default.nix b/pkgs/applications/networking/firewalk/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +, libnet
> +, libpcap
> +, libdnet
> +}:
> +
> +stdenv.mkDerivation rec {
> +    pname = "firewalk";
> +    version = "5.0-5";

```suggestion
    version = "5.0";
```
The number at the end is the debian revision number, so we don't need it.
