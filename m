From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] bloodhound-python: init at 1.0.1
Date: Wed, 05 Jul 2023 20:08:46 +0000
Message-ID: <241748.rc1253595710@nixpkgs.nixlore.dev>
In-Reply-To: <241748@nixpkgs.nixlore.dev>
References: <241748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241748#discussion_r1253595710
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bloodhound-python/default.nix b/pkgs/tools/security/bloodhound-python/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, fetchFromGitHub, python3 }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "bloodhound-python";

This should be called "bloodhound" as the package on PyPI is [called that way](https://pypi.org/project/bloodhound/) or `bloodhound-py` to avoid a conflict with [BloodHound](https://github.com/BloodHoundAD/BloodHound) which will most like be available in Nixpkgs soon as well.

```suggestion
  pname = "bloodhound-py";
```
