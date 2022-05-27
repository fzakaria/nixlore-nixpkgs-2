From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Fri, 27 May 2022 10:53:10 +0000
Message-ID: <145528.rc883502222@nixpkgs.nixlore.dev>
In-Reply-To: <145528.patch.d990057380fa@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev> <145528.patch.d990057380fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r883502222
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/copier/default.nix b/pkgs/tools/misc/copier/default.nix
> @@ -0,0 +1,61 @@
> +{ lib, gnused, poetry, git, python3, fetchFromGitHub }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "copier";
> +  version = "unstable-2021-11-10";

FWIW [Copier 6 was recently released](https://github.com/copier-org/copier/releases/tag/v6.0.0). You'd probably prefer to package that?
