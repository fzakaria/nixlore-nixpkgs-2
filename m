From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labgrid: 0.4.1 -> 23.0.1
Date: Wed, 17 May 2023 07:42:11 +0000
Message-ID: <229883.rc1196077985@nixpkgs.nixlore.dev>
In-Reply-To: <229883.patch.333f427b0361@nixpkgs.nixlore.dev>
References: <229883@nixpkgs.nixlore.dev> <229883.patch.333f427b0361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229883#discussion_r1196077985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -48,6 +49,7 @@ buildPythonPackage rec {
>      packaging
>      pexpect
>      pyserial
> +    pytest

Why does this need pytest?
