From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Mon, 05 Jul 2021 12:56:09 +0000
Message-ID: <123986.rc663910877@nixpkgs.nixlore.dev>
In-Reply-To: <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r663910877
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mparser/pcre.nix b/pkgs/development/ocaml-modules/mparser/pcre.nix
> @@ -0,0 +1,12 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "mparser-pcre";
> +  useDune2 = true;
> +
> +  inherit (mparser) src version;
> +
> +  buildInputs = [ ocaml_pcre mparser ];

```suggestion
  propagatedBuildInputs = [ ocaml_pcre mparser ];
```
