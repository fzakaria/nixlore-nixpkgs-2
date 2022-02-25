From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gtkme: init at version 1.5.1
Date: Fri, 25 Feb 2022 05:50:18 +0000
Message-ID: <161423.rc814492598@nixpkgs.nixlore.dev>
In-Reply-To: <161423.patch.ff845153ac41@nixpkgs.nixlore.dev>
References: <161423@nixpkgs.nixlore.dev> <161423.patch.ff845153ac41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161423#discussion_r814492598
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/gtkme/default.nix b/pkgs/development/python2-modules/gtkme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-NIUgnbfcHjbPfsH3CF2Bywo8owrdsi1wqDoMxOa+2U4=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config gobject-introspection ];
> +  buildInputs = [ pygobject3 gtk3 ];
> +

```suggestion

  pythonImportsCheck = [ "gtkme" ];

```
