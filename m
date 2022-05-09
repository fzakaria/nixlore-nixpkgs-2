From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrmt: init at 1.8, 1.8 -> unstable-04-24
Date: Mon, 09 May 2022 01:14:09 +0000
Message-ID: <163400.rc867572062@nixpkgs.nixlore.dev>
In-Reply-To: <163400.rc867555662@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev> <163400.rc867555662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400#discussion_r867572062
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/osrmt/default.nix b/pkgs/applications/science/engineering/osrmt/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "Requirements specification and management tool";
> +    homepage = "https://github.com/osrmt/osrmt";
> +    changelog = "https://github.com/osrmt/osrmt/releases";
> +    license = licenses.gpl2;

gpl2Plus https://github.com/osrmt/osrmt/blob/b4909cd81e53244c15fe4e1a9218a91e37f2965a/LICENSE#L299
