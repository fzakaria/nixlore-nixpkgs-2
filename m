From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdoc3: init at 0.9.1
Date: Tue, 20 Oct 2020 05:05:02 +0000
Message-ID: <97155.rc508211464@nixpkgs.nixlore.dev>
In-Reply-To: <97155.patch.3e28aad1624b@nixpkgs.nixlore.dev>
References: <97155@nixpkgs.nixlore.dev> <97155.patch.3e28aad1624b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97155#discussion_r508211464
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +, markdown
> +, setuptools-git
> +, setuptools_scm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pdoc3";
> +  version = "0.9.1";

```suggestion
  version = "0.9.1";
  disabled = pythonOlder "3.5";
```
