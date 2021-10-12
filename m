From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flitter: init at unstable-2020-10-05
Date: Tue, 12 Oct 2021 11:32:44 +0000
Message-ID: <122562.rc727042406@nixpkgs.nixlore.dev>
In-Reply-To: <122562.patch.b1460661fe8a@nixpkgs.nixlore.dev>
References: <122562@nixpkgs.nixlore.dev> <122562.patch.b1460661fe8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122562#discussion_r727042406
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/color/default.nix b/pkgs/development/ocaml-modules/color/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +buildDunePackage rec {
> +  pname = "color";
> +  version = "0.2.0";
> +
> +  useDune2 = true;
> +

```suggestion

  minimalOCamlVersion = "4.05";

```
