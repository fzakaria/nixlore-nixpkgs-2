From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocontextvars: Remove sqlalchemy dependency
Date: Fri, 17 Mar 2023 20:56:58 +0000
Message-ID: <221720.rc1140699905@nixpkgs.nixlore.dev>
In-Reply-To: <221720.patch.00cd62b7fc85@nixpkgs.nixlore.dev>
References: <221720@nixpkgs.nixlore.dev> <221720.patch.00cd62b7fc85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221720#discussion_r1140699905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocontextvars/default.nix b/pkgs/development/python-modules/aiocontextvars/default.nix
> @@ -25,10 +24,6 @@ buildPythonPackage rec {
>      pytest-runner
>    ];

```suggestion
```
pytest-runner is deprecated and does not work in the sandbox anyway
