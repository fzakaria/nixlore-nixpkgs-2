From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] privacyIDEA: 3.3 -> 3.5.1
Date: Fri, 19 Mar 2021 22:24:05 +0000
Message-ID: <116969.rc598003778@nixpkgs.nixlore.dev>
In-Reply-To: <116969.patch.d0a55e85bbb2@nixpkgs.nixlore.dev>
References: <116969@nixpkgs.nixlore.dev> <116969.patch.d0a55e85bbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116969#discussion_r598003778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydash/default.nix b/pkgs/development/python-modules/pydash/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  patches = [ ./0001-Only-build-unit-tests.patch ];
> +
> +  checkInputs = [ mock pytestCheckHook invoke ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/pydash/";

```suggestion
    homepage = "https://github.com/dgilland/pydash";
```
