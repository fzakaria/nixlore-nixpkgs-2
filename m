From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.voluptuous-serialize: enable tests
Date: Sun, 17 Jan 2021 08:57:20 +0000
Message-ID: <109483.rc559100068@nixpkgs.nixlore.dev>
In-Reply-To: <109483.rc558843589@nixpkgs.nixlore.dev>
References: <109483@nixpkgs.nixlore.dev> <109483.rc558843589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109483#discussion_r559100068
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/voluptuous-serialize/default.nix b/pkgs/development/python-modules/voluptuous-serialize/default.nix
> @@ -1,33 +1,32 @@
> [...]
> +, pytestCheckHook
> +}:
>  
>  buildPythonPackage rec  {
>    pname = "voluptuous-serialize";
>    version = "2.4.0";
>  
> -  disabled = !isPy3k;

Reverted, thanks.
