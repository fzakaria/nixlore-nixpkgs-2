From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pssh: 2.3.1 -> 2.3.4
Date: Wed, 27 Apr 2022 15:51:52 +0000
Message-ID: <170418.rc859966382@nixpkgs.nixlore.dev>
In-Reply-To: <170418.patch.2d5d1d4c1326@nixpkgs.nixlore.dev>
References: <170418@nixpkgs.nixlore.dev> <170418.patch.2d5d1d4c1326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170418#discussion_r859966382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pssh/default.nix b/pkgs/tools/networking/pssh/default.nix
> @@ -20,6 +20,8 @@ python2Packages.buildPythonApplication rec {
>      done
>    '';
>  
> +  doCheck = false;

Why?
