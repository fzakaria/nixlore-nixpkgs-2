From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update friture to master branch, add necessary python packages
Date: Thu, 03 Sep 2020 19:42:24 +0000
Message-ID: <93543.rc483213034@nixpkgs.nixlore.dev>
In-Reply-To: <93543.patch.0bd7760b9b2b@nixpkgs.nixlore.dev>
References: <93543@nixpkgs.nixlore.dev> <93543.patch.0bd7760b9b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93543#discussion_r483213034
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtmixer/default.nix b/pkgs/development/python-modules/rtmixer/default.nix
> @@ -0,0 +1,38 @@
> +{ fetchFromGitHub
> +, buildPythonPackage

```suggestion
, buildPythonPackage
, isPy27
```
