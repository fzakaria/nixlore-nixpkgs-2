From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.pfff: init at 2021-12-14
Date: Mon, 23 Jan 2023 23:32:38 +0000
Message-ID: <151722.rc1084677702@nixpkgs.nixlore.dev>
In-Reply-To: <151722.patch.fe1617402f5b@nixpkgs.nixlore.dev>
References: <151722@nixpkgs.nixlore.dev> <151722.patch.fe1617402f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151722#discussion_r1084677702
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/easy_logging_yojson/default.nix b/pkgs/development/ocaml-modules/easy_logging_yojson/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    ppx_deriving
> +    ppx_deriving_yojson
> +    easy_logging
> +  ];
> +
> +  useDune2 = true;

```suggestion
  duneVersion = "2";
```
