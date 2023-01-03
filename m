From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gym: remove unnecessary string interpolation
Date: Tue, 03 Jan 2023 21:21:35 +0000
Message-ID: <208846.rc1060965578@nixpkgs.nixlore.dev>
In-Reply-To: <208846.rc1060524866@nixpkgs.nixlore.dev>
References: <208846@nixpkgs.nixlore.dev> <208846.rc1060524866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208846#discussion_r1060965578
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>    src = fetchFromGitHub {
>      owner = "openai";
>      repo = pname;
> -    rev = "${version}";
> +    rev = version;

good point!
