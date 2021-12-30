From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Packaged extra JAX libs
Date: Thu, 30 Dec 2021 23:13:50 +0000
Message-ID: <152754.rc776888758@nixpkgs.nixlore.dev>
In-Reply-To: <152754.patch.06cd9df76da7@nixpkgs.nixlore.dev>
References: <152754@nixpkgs.nixlore.dev> <152754.patch.06cd9df76da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152754#discussion_r776888758
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treex/default.nix b/pkgs/development/python-modules/treex/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "treex";
> +  version = "0.6.7";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "cgarciae";
> +    repo = "${pname}";
> +    rev = "${version}";

```suggestion
    rev = version;
```
