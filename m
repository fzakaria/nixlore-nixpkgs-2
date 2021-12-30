From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Packaged extra JAX libs
Date: Thu, 30 Dec 2021 23:11:06 +0000
Message-ID: <152754.rc776888412@nixpkgs.nixlore.dev>
In-Reply-To: <152754.patch.02a65ca5752c@nixpkgs.nixlore.dev>
References: <152754@nixpkgs.nixlore.dev> <152754.patch.02a65ca5752c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152754#discussion_r776888412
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
