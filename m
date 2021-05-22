From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Sat, 22 May 2021 11:05:59 +0000
Message-ID: <123986.rc637389688@nixpkgs.nixlore.dev>
In-Reply-To: <123986.r666173401@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.r666173401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r637389688
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mparser-pcre/default.nix b/pkgs/development/ocaml-modules/mparser-pcre/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "murmour";
> +    repo = "mparser";
> +    rev = version;
> +    sha256 = "16j19v16r42gcsii6a337zrs5cxnf12ig0vaysxyr7sq5lplqhkx";
> +  };
> +
> +  buildInputs = [ ocamlPackages.ocaml_pcre ocamlPackages.mparser ];

```suggestion
  buildInputs = [ ocaml_pcre mparser ];
```
