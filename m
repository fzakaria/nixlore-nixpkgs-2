From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Wed, 28 Apr 2021 18:34:07 +0000
Message-ID: <121061.rc622439822@nixpkgs.nixlore.dev>
In-Reply-To: <121061@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r622439822
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [ setuptools boto3 awscli requests click pyyaml pydantic ];
> +
> +  # nimbo tests require an AWS instance
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Run machine learning jobs on AWS with a single command";
> +    homepage = "https://test.pypi.org/project/nimbo";

Use the project's homepage. This saves often a click ;-)

```suggestion
    homepage = "https://github.com/nimbo-sh/nimbo";
```
