From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewalk: init at 5.0
Date: Fri, 13 Oct 2023 04:16:16 +0000
Message-ID: <260590.rc1357739450@nixpkgs.nixlore.dev>
In-Reply-To: <260590.rc1356736565@nixpkgs.nixlore.dev>
References: <260590@nixpkgs.nixlore.dev> <260590.rc1356736565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260590#discussion_r1357739450
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalk/default.nix b/pkgs/applications/networking/firewalk/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +        hash = "sha256-luFTi4DnXbiNDI2uPgbtF4Y9m/SdxQBs+Dfdmck7mFU=";
> +    };
> +
> +    buildInputs = [ libnet libpcap libdnet ];
> +
> +    meta = with lib; {
> +        description = "Gateway ACL scanner";
> +        homepage = "http://www.packetfactory.net/firewalk";

Could you please read [this comment and document](https://github.com/NixOS/nixpkgs/pull/260356#issuecomment-1756820551)? Thanks.
