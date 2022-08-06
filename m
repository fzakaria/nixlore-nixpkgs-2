From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotags: reinit at 1.4.1
Date: Sat, 06 Aug 2022 00:26:35 +0000
Message-ID: <184562.rc939456008@nixpkgs.nixlore.dev>
In-Reply-To: <184562.rc939106197@nixpkgs.nixlore.dev>
References: <184562@nixpkgs.nixlore.dev> <184562.rc939106197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184562#discussion_r939456008
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotags/default.nix b/pkgs/development/tools/gotags/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = pname;
> +    rev = "4c0c4330071a994fbdfdff68f412d768fbcca313";
> +    sha256 = "sha256-cHTgt+zW6S6NDWBE6NxSXNPdn84CLD8WmqBe+uXN8sA=";
> +  };
> +
> +  meta = with lib; {
> +    description = "ctags-compatible tag generator for Go";
> +    homepage = "https://${goPackagePath}";

happy to move `goPackagePath` down, but is it critical that we repeat ourselves?
