From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-plus-plus: init at 1.3.3
Date: Wed, 23 Mar 2022 04:12:21 +0000
Message-ID: <162641.rc832831002@nixpkgs.nixlore.dev>
In-Reply-To: <162641.patch.614cef9232d0@nixpkgs.nixlore.dev>
References: <162641@nixpkgs.nixlore.dev> <162641.patch.614cef9232d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162641#discussion_r832831002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/redis-plus-plus/default.nix b/pkgs/development/libraries/redis-plus-plus/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "sewenew";
> +    repo = "redis-plus-plus";
> +    rev = "${version}";
> +    sha256 = "sha256-k4q5YbbbKKHXcL0nndzJPshzXS20ARz4Tdy5cBg7kMc=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  propagatedBuildInputs = [ hiredis ];

Why is this propagated?
