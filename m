From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jinja2-git: init at 1.1.0
Date: Fri, 20 Aug 2021 14:09:49 +0000
Message-ID: <134889.rc692977246@nixpkgs.nixlore.dev>
In-Reply-To: <134889.patch.479b48bd4db9@nixpkgs.nixlore.dev>
References: <134889@nixpkgs.nixlore.dev> <134889.patch.479b48bd4db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134889#discussion_r692977246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2_git/default.nix b/pkgs/development/python-modules/jinja2_git/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, fetchFromGitHub
> +, jinja2
> +, poetry-core
> +}:
> +
> +buildPythonPackage rec {
> +  version = "1.1.0";
> +  pname = "jinja2-git";

```suggestion
  pname = "jinja2-git";
  version = "1.1.0";
```
