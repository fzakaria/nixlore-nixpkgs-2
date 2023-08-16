From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Wed, 16 Aug 2023 18:40:57 +0000
Message-ID: <248155.rc1296297225@nixpkgs.nixlore.dev>
In-Reply-To: <248155.rc1291129152@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev> <248155.rc1291129152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#discussion_r1296297225
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildDunePackage rec {
> +  pname = "ocaml-protoc-plugin";
> +  version = "4.3.1";
> +
> +  duneVersion = "3";
> +
> +  minimalOcamlVersion = "4.13";
> +

I think I understand better the rationale, thanks for clarifying this. I removed the entries on the newest commit.
