From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.envs: 1.3 -> 1.4
Date: Tue, 03 May 2022 09:38:11 +0000
Message-ID: <171201.rc863614937@nixpkgs.nixlore.dev>
In-Reply-To: <171201.rc862887958@nixpkgs.nixlore.dev>
References: <171201@nixpkgs.nixlore.dev> <171201.rc862887958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171201#discussion_r863614937
X-GitHub-Login: fabaff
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

Sure
