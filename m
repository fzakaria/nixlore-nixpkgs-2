From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brother: 0.1.14 -> 0.1.17
Date: Sun, 13 Sep 2020 16:29:23 +0000
Message-ID: <97907.rc487549507@nixpkgs.nixlore.dev>
In-Reply-To: <97907.rc487548976@nixpkgs.nixlore.dev>
References: <97907@nixpkgs.nixlore.dev> <97907.rc487548976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97907#discussion_r487549507
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brother/default.nix b/pkgs/development/python-modules/brother/default.nix
> @@ -4,14 +4,14 @@
>  
>  buildPythonPackage rec {
>    pname = "brother";
> -  version = "0.1.14";
> +  version = "0.1.17";
>    disabled = pythonOlder "3.6";

Good catch. I forgot to nixpkgs-review.
