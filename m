From: "turlando" <turlando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slskd: init at 0.17.5
Date: Wed, 26 Apr 2023 17:43:37 +0000
Message-ID: <227059.rc1178208269@nixpkgs.nixlore.dev>
In-Reply-To: <227059.rc1174837579@nixpkgs.nixlore.dev>
References: <227059@nixpkgs.nixlore.dev> <227059.rc1174837579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227059#discussion_r1178208269
X-GitHub-Login: turlando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/slskd/default.nix b/pkgs/servers/web-apps/slskd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "slskd";
> +    repo = "slskd";
> +    rev = version;
> +    sha256 = "sha256-iIM29ZI3M9etbw4yzin+4f4cGHIt5qjIl7uzsTUCBc4=";
> +  };
> +
> +  runtimeDeps = [ mono ];

You're totally right, my bad. I tried again with my old nix file and I get the same error. I'm not sure why I thought it correctly ran, sorry.
