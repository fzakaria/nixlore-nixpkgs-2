From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.luv: init at 0.5.7
Date: Tue, 16 Mar 2021 09:24:16 +0000
Message-ID: <116490.rc594992095@nixpkgs.nixlore.dev>
In-Reply-To: <116490.rc594859409@nixpkgs.nixlore.dev>
References: <116490@nixpkgs.nixlore.dev> <116490.rc594859409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116490#discussion_r594992095
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +buildDunePackage rec {
> +  pname = "luv";
> +  version = "0.5.7";
> +  useDune2 = true;
> +
> +  src = fetchurl {

No, you can’t use `fetchFromGitHub` to download that file.
