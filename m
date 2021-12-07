From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdownify: init at 0.10.1
Date: Tue, 07 Dec 2021 16:02:02 +0000
Message-ID: <149376.rc764141353@nixpkgs.nixlore.dev>
In-Reply-To: <149376.patch.bd18b7894382@nixpkgs.nixlore.dev>
References: <149376@nixpkgs.nixlore.dev> <149376.patch.bd18b7894382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149376#discussion_r764141353
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdownify/default.nix b/pkgs/development/python-modules/markdownify/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, pytest
> +, lib
> +, fetchFromGitHub
> +}:
> +
> +buildPythonPackage rec {
> +  name = "markdownify";
> +  version = "2021-11-17";

Upstream is [tagging](https://github.com/matthewwithanm/python-markdownify/releases) their releases.

```suggestion
  version = "0.10.0";
```

The [commit](https://github.com/matthewwithanm/python-markdownify/commit/478b1c7e1364075ab8f6c8c3e00731cb06415793) you are fetching matches 0.10.0.
