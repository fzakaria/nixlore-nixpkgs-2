From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.protobuf: Fix cpp backend
Date: Tue, 07 Dec 2021 23:44:04 +0000
Message-ID: <147016.rc764444447@nixpkgs.nixlore.dev>
In-Reply-To: <147016.patch.fcbe3f1e37dd@nixpkgs.nixlore.dev>
References: <147016@nixpkgs.nixlore.dev> <147016.patch.fcbe3f1e37dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147016#discussion_r764444447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -19,8 +19,6 @@ buildPythonPackage {
>    inherit disabled;
>    doCheck = doCheck && !isPy27; # setuptools>=41.4 no longer collects correctly on python2
>  
> -  outputs = [ "out" "dev" ];

dev is empty. 👍🏼
