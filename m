From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Sun, 18 Oct 2020 08:30:57 +0000
Message-ID: <98093.rc507042447@nixpkgs.nixlore.dev>
In-Reply-To: <98093.rc506951653@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.rc506951653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r507042447
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
> @@ -0,0 +1,24 @@
> +{ buildPythonPackage, fetchFromGitHub, lib, six, pypblib, pytestCheckHook }:
> +
> +buildPythonPackage rec {
> +	pname = "python-sat";

Thank. Never took care about this configuration in my editor. I've added the editorconfig plugin and enabled non visible character display to my editor.
