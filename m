From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] changedetection-io: 0.39.22.1 -> 0.40.3
Date: Fri, 10 Mar 2023 23:19:04 +0000
Message-ID: <220538.rc1132962757@nixpkgs.nixlore.dev>
In-Reply-To: <220538.rc1132895034@nixpkgs.nixlore.dev>
References: <220538@nixpkgs.nixlore.dev> <220538.rc1132895034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220538#discussion_r1132962757
X-GitHub-Login: mweinelt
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

@SuperSandro2000 What abou this review comment?
