From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: init at 0.24.1
Date: Sun, 20 Nov 2022 23:31:42 +0000
Message-ID: <201877.rc1027374079@nixpkgs.nixlore.dev>
In-Reply-To: <201877.patch.030e5d815317@nixpkgs.nixlore.dev>
References: <201877@nixpkgs.nixlore.dev> <201877.patch.030e5d815317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201877#discussion_r1027374079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/process-compose/default.nix b/pkgs/applications/misc/process-compose/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "F1bonacc1";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "TKLLq6I+Mcvdz51m8nydTWcslBcQlJCJFoJ10SgfVWU=";
> +  };
> +
> +  ldflags = [ "-X main.version=v${version}" ];

Missing -s -w
