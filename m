From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.flask-restful: remove condition from patch
Date: Mon, 06 Jun 2022 17:49:35 +0000
Message-ID: <175416.rc890388706@nixpkgs.nixlore.dev>
In-Reply-To: <175416.rc884512168@nixpkgs.nixlore.dev>
References: <175416@nixpkgs.nixlore.dev> <175416.rc884512168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175416#discussion_r890388706
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-restful/default.nix b/pkgs/development/python-modules/flask-restful/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>      hash = "sha256-zOxlC4NdSBkhOMhTKa4Dc15s7VjpstnCFG1shMBvpT4=";
>    };
>  
> -  patches = lib.optionals (lib.versionAtLeast werkzeug.version "2.1.0") [

> I also don't think we should do that because it increases maintenance.

How would this increase maintenance?
