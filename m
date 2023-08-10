From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Thu, 10 Aug 2023 09:46:12 +0000
Message-ID: <248155.rc1289861881@nixpkgs.nixlore.dev>
In-Reply-To: <248155.rc1288997546@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev> <248155.rc1288997546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#discussion_r1289861881
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    description = "Maps google protobuf compiler to Ocaml types.";
> +    longDescription = ''
> +      The goal of Ocaml protoc plugin is to create an
> +      up to date plugin for the google protobuf compiler
> +      (protoc) to generate Ocaml types and serialization
> +      and de-serialization function from a .proto file.
> +    '';
> +    license = lib.licenses.mit;

Indeed, changed it.
