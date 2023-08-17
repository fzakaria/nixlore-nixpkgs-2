From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Thu, 17 Aug 2023 10:32:36 +0000
Message-ID: <248155.rc1297032840@nixpkgs.nixlore.dev>
In-Reply-To: <248155.rc1296342523@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev> <248155.rc1296342523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#discussion_r1297032840
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +  doCheck = true;
> +  nativeCheckInputs = [ protobuf ];
> +
> +  meta = {
> +    description = "Maps google protobuf compiler to Ocaml types.";
> +    homepage =
> +      "https://github.com/issuu/ocaml-protoc-plugin";

Changed it anyway for consistency :)
