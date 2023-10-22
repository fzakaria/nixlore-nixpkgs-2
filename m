From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.blinkpy: use pyproject
Date: Sun, 22 Oct 2023 18:16:09 +0000
Message-ID: <258676.rc1367948162@nixpkgs.nixlore.dev>
In-Reply-To: <258676.patch.2cf2e55e8e03@nixpkgs.nixlore.dev>
References: <258676@nixpkgs.nixlore.dev> <258676.patch.2cf2e55e8e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258676#discussion_r1367948162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blinkpy/default.nix b/pkgs/development/python-modules/blinkpy/default.nix
> @@ -26,6 +27,11 @@ buildPythonPackage rec {
>      hash = "sha256-r8kf5L6bvtivqd9dSi8om1wIi8IHmipKFckNMPT515I=";
>    };
>  
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

```suggestion
```

That should not be required. https://github.com/pypa/setuptools/commit/f7d30a9529378cf69054b5176249e5457aaf640a
