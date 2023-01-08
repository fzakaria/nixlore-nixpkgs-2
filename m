From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Sun, 08 Jan 2023 01:51:02 +0000
Message-ID: <208333.rc1064069842@nixpkgs.nixlore.dev>
In-Reply-To: <208333.patch.deead5ccfa24@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.patch.deead5ccfa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1064069842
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

this works, and despite coming from [a gist](https://gist.github.com/PedroHLC/e6cefa4dce6474d27f3a91f4ff929a67) and feeling like a bodge, seems canonical based on [upstream comments](https://github.com/abathur/resholve/issues/77#issuecomment-1076494874)?

@abathur: can you assist me in the "ideal outcome", and show me how to "improve resholve and/or binlore", as I am keen "to fix it for everyone"?
