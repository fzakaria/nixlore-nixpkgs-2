From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icontract: init at 2.6.1
Date: Sun, 15 May 2022 12:16:23 +0000
Message-ID: <173140.rc873160506@nixpkgs.nixlore.dev>
In-Reply-To: <173140.patch.4ec57fea9c4f@nixpkgs.nixlore.dev>
References: <173140@nixpkgs.nixlore.dev> <173140.patch.4ec57fea9c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173140#discussion_r873160506
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, pythonOlder
> +, fetchFromGitHub
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dpcontracts";
> +  # does not have any kind of versioning
> +  version = "45cb8542272c2ebe095c6efb97aa9407ddc8bf3c";

```suggestion
  version = "unstable-YYYY-MM-DD";
```
You could ask upstream to cut a release.
