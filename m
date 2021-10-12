From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flitter: init at unstable-2020-10-05
Date: Tue, 12 Oct 2021 20:03:41 +0000
Message-ID: <122562.rc727458092@nixpkgs.nixlore.dev>
In-Reply-To: <122562.rc692932640@nixpkgs.nixlore.dev>
References: <122562@nixpkgs.nixlore.dev> <122562.rc692932640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122562#discussion_r727458092
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flitter/default.nix b/pkgs/tools/misc/flitter/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, fetchFromGitHub
> +, makeWrapper
> +, python3
> +}:
> +
> +ocamlPackages.buildDunePackage rec {
> +  pname = "flitter";
> +  version = "unstable-2020-10-05";

Done
