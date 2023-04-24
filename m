From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owncloud-client: 2.11.0.8354 -> 3.2.1
Date: Mon, 24 Apr 2023 10:28:10 +0000
Message-ID: <226181.rc1175092374@nixpkgs.nixlore.dev>
In-Reply-To: <226181.patch.b8e9168ca74d@nixpkgs.nixlore.dev>
References: <226181@nixpkgs.nixlore.dev> <226181.patch.b8e9168ca74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226181#discussion_r1175092374
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix b/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.13.2";
> +
> +  srcs = (fetchFromGitHub {
> +    owner = "owncloud";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-gbrA8P+ukQAiF2czC2szw3fJv1qoPJyMQ72t7PqB5/s=";
> +  });

Remove parenthesis and this can also just use `src` instead of `srcs`.
