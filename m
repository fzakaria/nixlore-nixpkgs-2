From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-git-revision-date-localized-plugin: init at 1.2.0
Date: Fri, 28 Jul 2023 09:11:07 +0000
Message-ID: <242851.rc1277308436@nixpkgs.nixlore.dev>
In-Reply-To: <242851.rc1276916234@nixpkgs.nixlore.dev>
References: <242851@nixpkgs.nixlore.dev> <242851.rc1276916234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242851#discussion_r1277308436
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix b/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    gitpython
> +    mkdocs
> +    pytz
> +  ];
> +
> +  pythonImportsCheck = [ "mkdocs_git_revision_date_localized_plugin" ];
> +
> +  meta = with lib; {

Good idea, done!
