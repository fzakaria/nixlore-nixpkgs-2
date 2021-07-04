From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-book: init at 0.0.14.fix
Date: Sun, 04 Jul 2021 02:08:01 +0000
Message-ID: <129176.rc663433472@nixpkgs.nixlore.dev>
In-Reply-To: <129176.rc663428958@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev> <129176.rc663428958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176#discussion_r663433472
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/beam-book/default.nix b/pkgs/tools/misc/beam-book/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    repo = "theBeamBook";
> +    rev = version;
> +    sha256 = "06r19063a9s6hg84garn83rn4cnnkvs58x3j68zvf94mwsmfs86h";
> +    leaveDotGit = true;
> +  };
> +
> +  erlangGenOp = fetchFromGitHub {
> +    name = "erlang.tar.gz";

Similar point as raised in https://github.com/NixOS/nixpkgs/pull/129176#discussion_r663433310.
