From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owncloud-client: 2.11.0.8354 -> 3.2.1
Date: Mon, 24 Apr 2023 10:36:01 +0000
Message-ID: <226181.rc1175099955@nixpkgs.nixlore.dev>
In-Reply-To: <226181.rc1175089001@nixpkgs.nixlore.dev>
References: <226181@nixpkgs.nixlore.dev> <226181.rc1175089001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226181#discussion_r1175099955
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
> @@ -1,16 +1,32 @@
> [...]
> +  libregraph = callPackage ./libre-graph-api-cpp-qt-client.nix { };
> +
> +  src = (fetchFromGitHub {
> +    owner = "owncloud";
> +    repo = "client";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-39tpvzlTy3KRxg8DzCQW2VnsaLqJ+dNQRur2TqRZytE=";
> +  });

aha right, noted, will refactor when 4.0.0 is out.
