From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Mon, 26 Sep 2022 15:40:07 +0000
Message-ID: <188389.rc980212290@nixpkgs.nixlore.dev>
In-Reply-To: <188389.patch.d6b2fb36a179@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.patch.d6b2fb36a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r980212290
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/repr/default.nix b/pkgs/development/ocaml-modules/repr/default.nix
> @@ -1,16 +1,18 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = "repr";
> +    rev = version;
> +    sha256 = "sha256-jF8KmaG07CT26O/1ANc6s1yHFJqhXDtd0jgTA04tIgw=";
>    };
>  
>    minimumOCamlVersion = "4.08";

repr:

```
minimalOCamlVersion
```
