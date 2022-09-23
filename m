From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dm-sonnet: mark broken
Date: Fri, 23 Sep 2022 20:11:09 +0000
Message-ID: <192655.rc979032210@nixpkgs.nixlore.dev>
In-Reply-To: <192655.patch.87e92f312182@nixpkgs.nixlore.dev>
References: <192655@nixpkgs.nixlore.dev> <192655.patch.87e92f312182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192655#discussion_r979032210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
> @@ -50,5 +50,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/deepmind/sonnet";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ onny ];
> +    broken = true; # at 2022-09-23

Please add a comment so that we know about the dependency issue.
