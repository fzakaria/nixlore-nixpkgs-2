From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frameioclient: add package to nixpkgs
Date: Thu, 25 Jun 2020 17:43:40 +0000
Message-ID: <91464.rc445730144@nixpkgs.nixlore.dev>
In-Reply-To: <91464.patch.8383e2638567@nixpkgs.nixlore.dev>
References: <91464@nixpkgs.nixlore.dev> <91464.patch.8383e2638567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91464#discussion_r445730144
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frameioclient/default.nix b/pkgs/development/python-modules/frameioclient/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +, requests
> +, urllib3
> +, importlib-metadata
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "frameioclient";
> +  version = "0.7.5";

NIT
```suggestion
  version = "0.7.5";

```
