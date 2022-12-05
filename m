From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.boa-api: init at 0.1.14
Date: Mon, 05 Dec 2022 21:00:35 +0000
Message-ID: <200072.rc1040090599@nixpkgs.nixlore.dev>
In-Reply-To: <200072.patch.73a0dfb4498d@nixpkgs.nixlore.dev>
References: <200072@nixpkgs.nixlore.dev> <200072.patch.73a0dfb4498d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200072#discussion_r1040090599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boa-api/default.nix b/pkgs/development/python-modules/boa-api/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "boa-api";
> +  version = "0.1.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "boalang";
> +    repo = "api-python";
> +    rev = "8da603917e8df7a1b97be0eabf341efa8f8a7004";

```suggestion
    rev = "v${version}";
```
