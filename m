From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firewalk: init at 5.0
Date: Wed, 11 Oct 2023 06:07:48 +0000
Message-ID: <260356.rc1354143542@nixpkgs.nixlore.dev>
In-Reply-To: <260356.patch.bbfc4cac09d7@nixpkgs.nixlore.dev>
References: <260356@nixpkgs.nixlore.dev> <260356.patch.bbfc4cac09d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260356#discussion_r1354143542
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalk/default.nix b/pkgs/applications/networking/firewalk/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    };
> +
> +    buildInputs = [ libnet libpcap libdnet ];
> +
> +    meta = with lib; {
> +        description = "Gateway ACL scanner";
> +        homepage = "https://salsa.debian.org/pkg-security-team/firewalk";
> +        platforms = platforms.linux;

```suggestion
        platforms = platforms.linux;
        license = licenses.bsd2;
        maintainers = with maintainers; [ Tochiaha ];
```
