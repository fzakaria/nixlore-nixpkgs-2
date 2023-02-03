From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Fri, 03 Feb 2023 01:35:31 +0000
Message-ID: <213832.rc1095259259@nixpkgs.nixlore.dev>
In-Reply-To: <213832.patch.fc50807657bc@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.patch.fc50807657bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1095259259
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sail/default.nix b/pkgs/development/ocaml-modules/sail/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    rev = version;
> +    hash = "sha256-eNdFOSzkniNvSCZeORRJ/IYAu+9P4HSouwmhd4BQLPk=";
> +  };
> +
> +  duneVersion = "3";
> +  minimalOCamlVersion = "4.08";
> +
> +  nativeBuildInputs = [ base64 omd menhir ott linenoise dune-site pprint makeWrapper ];

Also keep them one per line.
