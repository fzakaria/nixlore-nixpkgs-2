From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch2: repair build
Date: Thu, 17 Aug 2023 15:06:42 +0000
Message-ID: <249747.rc1297362018@nixpkgs.nixlore.dev>
In-Reply-To: <249747.patch.d4a11870d92e@nixpkgs.nixlore.dev>
References: <249747@nixpkgs.nixlore.dev> <249747.patch.d4a11870d92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249747#discussion_r1297362018
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notmuch2/default.nix b/pkgs/development/python-modules/notmuch2/default.nix
> @@ -20,17 +20,20 @@ buildPythonPackage {
> [...]
>    '';
> 
>    # no tests
>    doCheck = false;
>    pythonImportsCheck = [ "notmuch2" ];
> 
>    meta = with lib; {
> -    broken = stdenv.isDarwin;

Is this unrelated, or was it only broken on darwin?
