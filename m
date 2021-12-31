From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.treeo: init at 0.0.9
Date: Fri, 31 Dec 2021 19:40:28 +0000
Message-ID: <152975.rc777049230@nixpkgs.nixlore.dev>
In-Reply-To: <152975.patch.f26a7d5a781f@nixpkgs.nixlore.dev>
References: <152975@nixpkgs.nixlore.dev> <152975.patch.f26a7d5a781f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152975#discussion_r777049230
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "treeo";
> +  version = "0.0.9";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "cgarciae";
> +    repo = "${pname}";
> +    rev = "${version}";

```suggestion
    rev = version;
```
