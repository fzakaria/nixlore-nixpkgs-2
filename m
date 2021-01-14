From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diskcache: 4.1.0 -> 5.1.0
Date: Thu, 14 Jan 2021 23:59:40 +0000
Message-ID: <109362.rc557776679@nixpkgs.nixlore.dev>
In-Reply-To: <109362.rc557439696@nixpkgs.nixlore.dev>
References: <109362@nixpkgs.nixlore.dev> <109362.rc557439696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109362#discussion_r557776679
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diskcache/default.nix b/pkgs/development/python-modules/diskcache/default.nix
> @@ -28,8 +28,6 @@ buildPythonPackage rec {
>      mock
>    ];
>  
> -  disabled = lib.versionAtLeast django.version "2.0";
> -
>    checkPhase = ''
>      pytest

done (I think). Tests pass + dependencies still work.
