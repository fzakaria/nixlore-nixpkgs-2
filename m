From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] changedetection-io: 0.39.22.1 -> 0.40.3
Date: Fri, 10 Mar 2023 19:51:49 +0000
Message-ID: <220538.rc1132816483@nixpkgs.nixlore.dev>
In-Reply-To: <220538.rc1132811982@nixpkgs.nixlore.dev>
References: <220538@nixpkgs.nixlore.dev> <220538.rc1132811982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220538#discussion_r1132816483
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-expects-json/default.nix b/pkgs/development/python-modules/flask-expects-json/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-TvGGqG8QVyohr4LlSVRt7aAkMmYotKls0U06D3F1TWI=";
> +  };
> +
> +  propagatedBuildInputs = [ flask jsonschema ];
> +
> +  # tests aren't included in sdist and don't pass on current flask

Done.
