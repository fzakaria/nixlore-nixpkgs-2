From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.envs: 1.3 -> 1.4
Date: Mon, 02 May 2022 14:20:52 +0000
Message-ID: <171201.rc862887958@nixpkgs.nixlore.dev>
In-Reply-To: <171201.patch.a032d2f24411@nixpkgs.nixlore.dev>
References: <171201@nixpkgs.nixlore.dev> <171201.patch.a032d2f24411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171201#discussion_r862887958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/envs/default.nix b/pkgs/development/python-modules/envs/default.nix
> @@ -39,12 +39,14 @@ buildPythonPackage rec {
>  
>    checkPhase = ''
>      runHook preCheck
> -
>      nosetests --with-isolation
> -

Please keep the new lines here.
