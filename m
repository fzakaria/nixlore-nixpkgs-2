From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.yamllint:_1.31.0_->_1.32.0,_swi?= =?utf-8?q?tch_to_github_source,_=E2=80=A6?=
Date: Thu, 22 Jun 2023 13:17:31 +0000
Message-ID: <238983.rc1238516148@nixpkgs.nixlore.dev>
In-Reply-To: <238983.rc1237682882@nixpkgs.nixlore.dev>
References: <238983@nixpkgs.nixlore.dev> <238983.rc1237682882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238983#discussion_r1238516148
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamllint/default.nix b/pkgs/development/python-modules/yamllint/default.nix
> @@ -45,7 +52,7 @@ buildPythonPackage rec {
>      description = "A linter for YAML files";
>      homepage = "https://github.com/adrienverge/yamllint";
>      changelog = "https://github.com/adrienverge/yamllint/blob/v${version}/CHANGELOG.rst";
> -    license = licenses.gpl3Plus;
> +    license = licenses.gpl3Only;

Opened PR upstream: https://github.com/adrienverge/yamllint/pull/580
