From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python310Packages.aiohttp:_remove_pytest-xdist_?= =?utf-8?q?again_and_add_a_commen=E2=80=A6?=
Date: Wed, 10 May 2023 17:01:48 +0000
Message-ID: <231076.rc1190185695@nixpkgs.nixlore.dev>
In-Reply-To: <231076.patch.0f8d279ceb0d@nixpkgs.nixlore.dev>
References: <231076@nixpkgs.nixlore.dev> <231076.patch.0f8d279ceb0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231076#discussion_r1190185695
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -81,12 +80,12 @@ buildPythonPackage rec {
>      idna-ssl
>    ];
>  
> +  # NOTE: pytest-xdist cannot be added because it is flaky

```suggestion
  # NOTE: pytest-xdist cannot be added because it is flaky. See https://github.com/NixOS/nixpkgs/issues/230597 for more info.
```
