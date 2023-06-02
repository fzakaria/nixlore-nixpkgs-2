From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint: 1.8.7 -> 1.9.0
Date: Fri, 02 Jun 2023 16:55:11 +0000
Message-ID: <235039.rc1214606821@nixpkgs.nixlore.dev>
In-Reply-To: <235039.patch.63a6f4d9e618@nixpkgs.nixlore.dev>
References: <235039@nixpkgs.nixlore.dev> <235039.patch.63a6f4d9e618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235039#discussion_r1214606821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/class-doc/default.nix b/pkgs/development/python-modules/class-doc/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "class-doc";
> +  version = "0.2.6";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "danields761";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
