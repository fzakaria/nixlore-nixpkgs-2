From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitm6: init at 0.3.0
Date: Thu, 10 Aug 2023 14:43:37 +0000
Message-ID: <246382.rc1290244943@nixpkgs.nixlore.dev>
In-Reply-To: <246382.patch.95ba50f055ae@nixpkgs.nixlore.dev>
References: <246382@nixpkgs.nixlore.dev> <246382.patch.95ba50f055ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246382#discussion_r1290244943
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mitm6/default.nix b/pkgs/tools/security/mitm6/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = with python3.pkgs; [
> +    scapy
> +    future
> +    twisted
> +    netifaces
> +  ];
> +
> +  doCheck = false;

While you are at it, would you please add a comment on the reason for `doCheck = false`?
