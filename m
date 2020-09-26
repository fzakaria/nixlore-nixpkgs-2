From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-privacy: init at 2.0.0
Date: Sat, 26 Sep 2020 19:26:15 +0000
Message-ID: <98773.rc495487499@nixpkgs.nixlore.dev>
In-Reply-To: <98773.patch.4645c08db1ca@nixpkgs.nixlore.dev>
References: <98773@nixpkgs.nixlore.dev> <98773.patch.4645c08db1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98773#discussion_r495487499
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +     click
> +     setuptools_scm
> +   ];
> +
> +   meta = with lib; {
> +     description = "Quickly rewrite git repository history";
> +     license = licenses.mit;
> +     homepage = "https://github.com/newren/git-filter-repo";

please add yourself as maintainer
