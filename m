From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pydiscourse: init at 1.4.0
Date: Tue, 29 Aug 2023 17:49:49 +0000
Message-ID: <252145.rc1309168596@nixpkgs.nixlore.dev>
In-Reply-To: <252145.patch.42b7ffe5611a@nixpkgs.nixlore.dev>
References: <252145@nixpkgs.nixlore.dev> <252145.patch.42b7ffe5611a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252145#discussion_r1309168596
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydiscourse/default.nix b/pkgs/development/python-modules/pydiscourse/default.nix
> @@ -0,0 +1,34 @@
> +{
> +  buildPythonPackage,
> +  fetchFromGitHub ,
> +  lib,
> +  pythonAtLeast,
> +  requests,
> +}:

```suggestion
{ lib
, buildPythonPackage
, fetchFromGitHub
, requests
}:
```

`pythonAtLeast` is not used.
