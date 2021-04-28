From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Wed, 28 Apr 2021 22:51:55 +0000
Message-ID: <121061.rc622618862@nixpkgs.nixlore.dev>
In-Reply-To: <121061.rc622498157@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev> <121061.rc622498157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r622618862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  # nimbo tests require an AWS instance
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Run machine learning jobs on AWS with a single command";
> +    homepage = "https://test.pypi.org/project/nimbo";
> +    license = licenses.bsl11;
> +    maintainers = with maintainers; [ alex-eyre ];

```suggestion
    maintainers = with maintainers; [ alex-eyre noreferences ];
```
