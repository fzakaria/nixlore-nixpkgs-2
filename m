From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.lambdapi: init at 2.2.1
Date: Fri, 09 Sep 2022 05:57:15 +0000
Message-ID: <190409.rc966651228@nixpkgs.nixlore.dev>
In-Reply-To: <190409.patch.086e5abbcb23@nixpkgs.nixlore.dev>
References: <190409@nixpkgs.nixlore.dev> <190409.patch.086e5abbcb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190409#discussion_r966651228
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/timed/default.nix b/pkgs/development/ocaml-modules/timed/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rlepigre";
> +    repo = "ocaml-${pname}";
> +    rev = version;
> +    sha256 = "sha256-wUoI9j/j0IGYW2NfJHmyR2XEYfYejyoYLWnKsuWdFas=";
> +  };
> +
> +  minimumOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.08";
```
