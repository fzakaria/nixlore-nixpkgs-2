From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.domain-local-await:_0.2.0_?= =?utf-8?q?=E2=86=92_0.2.1;_ocamlPackages.thread-table:_init_at_0.1.0?=
Date: Thu, 22 Jun 2023 13:59:32 +0000
Message-ID: <238937.rc1238576154@nixpkgs.nixlore.dev>
In-Reply-To: <238937.patch.44ff8583ff17@nixpkgs.nixlore.dev>
References: <238937@nixpkgs.nixlore.dev> <238937.patch.44ff8583ff17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238937#discussion_r1238576154
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/thread-table/default.nix b/pkgs/development/ocaml-modules/thread-table/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +buildDunePackage rec {
> +  pname = "thread-table";
> +  version = "0.1.0";
> +
> +  minimalOCamlVersion = "4.08";
> +  duneVersion = "3";

This line is not necessary.
