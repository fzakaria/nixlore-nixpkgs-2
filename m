From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpair : Updated version and pytest enabled
Date: Wed, 19 May 2021 07:26:50 +0000
Message-ID: <123630.rc634979541@nixpkgs.nixlore.dev>
In-Reply-To: <123630.patch.f34812b863e5@nixpkgs.nixlore.dev>
References: <123630@nixpkgs.nixlore.dev> <123630.patch.f34812b863e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123630#discussion_r634979541
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpair/default.nix b/pkgs/development/python-modules/fastpair/default.nix
> @@ -19,9 +19,6 @@ buildPythonPackage {
>      scipy
>    ];
>  
> -  # Does not support pytest 4 https://github.com/carsonfarmer/fastpair/issues/14
> -  doCheck = false;
> -

Could we switch to use `pytestCheckHook`?
