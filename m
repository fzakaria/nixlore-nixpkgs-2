From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sing-box: init at 1.1.1
Date: Wed, 28 Dec 2022 09:33:54 +0000
Message-ID: <208069.rc1058194987@nixpkgs.nixlore.dev>
In-Reply-To: <208069.patch.433a78bcdb65@nixpkgs.nixlore.dev>
References: <208069@nixpkgs.nixlore.dev> <208069.patch.433a78bcdb65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208069#discussion_r1058194987
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sing-box/default.nix b/pkgs/tools/networking/sing-box/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "with_v2ray_api"
> +    "with_gvisor"
> +  ];
> +
> +  subPackages = [
> +    "cmd/sing-box"
> +  ];
> +

Could you add shell completions in the `postInstall` block as well, please? See https://github.com/NixOS/nixpkgs/blob/8b6d55d9695afa3a5fe2634428ad9d507ad20fa3/pkgs/tools/misc/changelogger/default.nix#L29-L34 for an example.
