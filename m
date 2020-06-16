From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pantalaimon: fix build
Date: Tue, 16 Jun 2020 10:45:27 +0000
Message-ID: <89694.rc440757582@nixpkgs.nixlore.dev>
In-Reply-To: <89694.rc440450616@nixpkgs.nixlore.dev>
References: <89694@nixpkgs.nixlore.dev> <89694.rc440450616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89694#discussion_r440757582
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asynctest/default.nix b/pkgs/development/python-modules/asynctest/default.nix
> @@ -17,9 +17,10 @@ buildPythonPackage rec {
>        --replace "test_events_watched_outside_test_are_ignored" "xtest_events_watched_outside_test_are_ignored"
>    '';
>  
> -  checkPhase = ''
> -    ${python.interpreter} -m unittest test
> -  '';

restored
