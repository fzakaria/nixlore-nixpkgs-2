From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdtoolkit: init at 3.3.1
Date: Sat, 19 Nov 2022 16:43:35 +0000
Message-ID: <160040.rc1027113889@nixpkgs.nixlore.dev>
In-Reply-To: <160040.patch.e94f50a04463@nixpkgs.nixlore.dev>
References: <160040@nixpkgs.nixlore.dev> <160040.patch.e94f50a04463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160040#discussion_r1027113889
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdtoolkit/default.nix b/pkgs/development/python-modules/gdtoolkit/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "0.8.0";
> +  src = fetchFromGitHub {
> +    owner = "lark-parser";
> +    repo = "lark";
> +    rev = version;
> +    sha256 = "su7kToZ05OESwRCMPG6Z+XlFUvbEb3d8DgsTEcPJMg4=";
> +  };
> +});

Overrides like that are no allowed when using `buildPythonPackage`.

See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook
