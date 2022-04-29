From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt-2-simple: init at 0.8.1
Date: Fri, 29 Apr 2022 10:20:59 +0000
Message-ID: <170713.rc861677300@nixpkgs.nixlore.dev>
In-Reply-To: <170713.patch.b123419b91b9@nixpkgs.nixlore.dev>
References: <170713@nixpkgs.nixlore.dev> <170713.patch.b123419b91b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170713#discussion_r861677300
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt-2-simple/default.nix b/pkgs/development/python-modules/gpt-2-simple/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pytestCheckHook, regex, requests

pytestcheckhook isnt used
