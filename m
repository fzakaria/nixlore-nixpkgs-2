From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 03:43:14 +0000
Message-ID: <213222.rc1090149601@nixpkgs.nixlore.dev>
In-Reply-To: <213222.rc1090098176@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.rc1090098176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090149601
X-GitHub-Login: Et7f3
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
> +  SAIL_DIR = "$out";

Which part in the project need this ? maybe their is a better way.
