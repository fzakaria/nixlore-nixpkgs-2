From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkcut: init at 2.1.1
Date: Mon, 03 Aug 2020 17:10:51 +0000
Message-ID: <92990.rc464546475@nixpkgs.nixlore.dev>
In-Reply-To: <92990.patch.c14b6828ddfc@nixpkgs.nixlore.dev>
References: <92990@nixpkgs.nixlore.dev> <92990.patch.c14b6828ddfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92990#discussion_r464546475
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bytecode/default.nix b/pkgs/development/python-modules/bytecode/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "bytecode";
> +  version = "0.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "vstinner";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
