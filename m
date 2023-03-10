From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] changedetection-io: 0.39.22.1 -> 0.40.3
Date: Fri, 10 Mar 2023 21:12:10 +0000
Message-ID: <220538.rc1132895034@nixpkgs.nixlore.dev>
In-Reply-To: <220538.patch.3279cb4433fe@nixpkgs.nixlore.dev>
References: <220538@nixpkgs.nixlore.dev> <220538.patch.3279cb4433fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220538#discussion_r1132895034
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-expects-json/default.nix b/pkgs/development/python-modules/flask-expects-json/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = version;
> +    hash = "sha256-CUxuwqjjAb9Fy6xWtX1WtSANYaYr5//vY8k89KghYoQ=";
> +  };
> +
> +  propagatedBuildInputs = [ flask jsonschema ];
> +
> +  # tests aren't included in sdist and don't pass on current flask
> +  doCheck = false;

It's possible to execute some tests, see https://github.com/NixOS/nixpkgs/pull/218018/commits/65f3d3bd9c8f196afb0b4baeccbd499ebaba187d
