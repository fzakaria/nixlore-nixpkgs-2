From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Sun, 08 Jan 2023 02:28:37 +0000
Message-ID: <208333.rc1064072294@nixpkgs.nixlore.dev>
In-Reply-To: <208333.rc1064069842@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.rc1064069842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1064072294
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      iproute2
> +      jq
> +      wireguard-tools
> +    ];
> +    execer = [
> +      "cannot:${iproute2}/bin/ip"
> +      "cannot:${wireguard-tools}/bin/wg-quick"
> +    ];

yeah, your call on if you want to spawn a ticket based on this in resholve or hit me up on [matrix](https://github.com/NixOS/nixpkgs/blob/d87fcbe3cd948f8f1616723d2ed2e05f13ca13a5/maintainers/maintainer-list.nix#L14561); I will resolve this to ensure that there is no confusion about the status of this pr
