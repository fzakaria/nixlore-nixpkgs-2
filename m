From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: 1.5.1 -> 1.6.1
Date: Sun, 28 Mar 2021 23:53:12 +0000
Message-ID: <117624.rc602952690@nixpkgs.nixlore.dev>
In-Reply-To: <117624.patch.b036fe2fede8@nixpkgs.nixlore.dev>
References: <117624@nixpkgs.nixlore.dev> <117624.patch.b036fe2fede8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117624#discussion_r602952690
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
> @@ -34,7 +45,7 @@ python2Packages.buildPythonApplication rec {
>        interfaces, and forensic capabilities. It can be run on Windows, Linux,
>        Mac OS X and UEFI shell.
>      '';
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;

Thanks!
