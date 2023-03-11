From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hase: init at unstable-2020-10-06
Date: Sat, 11 Mar 2023 16:24:22 +0000
Message-ID: <220664.rc1133115909@nixpkgs.nixlore.dev>
In-Reply-To: <220664.patch.f12931cc6864@nixpkgs.nixlore.dev>
References: <220664@nixpkgs.nixlore.dev> <220664.patch.f12931cc6864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220664#discussion_r1133115909
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hase/default.nix b/pkgs/games/hase/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "theZiz";
> +    repo = "hase";
> +    rev = "31d6840cdf0c72fc459f10402dae7726096b2974";
> +    hash = "sha256-d9So3E8nCQJ1/BdlwMkGbaFPT9mkX1VzlDGKp71ptEE=";
> +  };
> +  patches = [ ./prefer-dynamic.patch ];

```suggestion

  patches = [ ./prefer-dynamic.patch ];
```
