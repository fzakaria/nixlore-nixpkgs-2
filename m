From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pontos: 23.3.5 -> 23.3.6
Date: Thu, 23 Mar 2023 05:30:19 +0000
Message-ID: <222587.rc1145695941@nixpkgs.nixlore.dev>
In-Reply-To: <222587.patch.4697b9b09a9f@nixpkgs.nixlore.dev>
References: <222587@nixpkgs.nixlore.dev> <222587.patch.4697b9b09a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222587#discussion_r1145695941
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pontos/default.nix b/pkgs/development/python-modules/pontos/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pontos";
> -  version = "23.3.5";
> +  version = "23.3.6";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

Or 3.9? See https://github.com/greenbone/pontos/compare/v23.3.5...v23.3.6#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R38
