From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appthreat-depscan: init at 2.1.0
Date: Tue, 25 Jan 2022 15:27:25 +0000
Message-ID: <156159.rc791830982@nixpkgs.nixlore.dev>
In-Reply-To: <156159.rc790876021@nixpkgs.nixlore.dev>
References: <156159@nixpkgs.nixlore.dev> <156159.rc790876021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156159#discussion_r791830982
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, orjson
> +, semver
> +, packageurl-python
> +, pythonOlder
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage {

Ups, that was a rookie mistake. Thanks.
