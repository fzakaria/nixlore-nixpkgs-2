From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.humanize: 4.6.0 -> 4.7.0
Date: Sat, 22 Jul 2023 23:09:01 +0000
Message-ID: <244890.rc1271357454@nixpkgs.nixlore.dev>
In-Reply-To: <244890.rc1271357376@nixpkgs.nixlore.dev>
References: <244890@nixpkgs.nixlore.dev> <244890.rc1271357376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244890#discussion_r1271357454
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "humanize";
> -  version = "4.6.0";
> +  version = "4.7.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

The conditional dependency on importlib-metadata can also be dropped, otherwise LGTM
