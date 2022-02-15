From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.expecttest: init at 0.1.3
Date: Tue, 15 Feb 2022 21:04:45 +0000
Message-ID: <160197.rc807313830@nixpkgs.nixlore.dev>
In-Reply-To: <160197.patch.da2b767621fd@nixpkgs.nixlore.dev>
References: <160197@nixpkgs.nixlore.dev> <160197.patch.da2b767621fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160197#discussion_r807313830
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expecttest/default.nix b/pkgs/development/python-modules/expecttest/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +# Check inputs
> +, python
> +, hypothesis
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "expecttest";
> +  version = "0.1.3";

`4be7413` doesn't point to 0.1.3.

```suggestion
  version = "unstable-2021-08-30";
```
