From: "npatsakula" <npatsakula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.natasha: init at 1.6.0
Date: Fri, 08 Sep 2023 16:35:45 +0000
Message-ID: <253417.rc1320093609@nixpkgs.nixlore.dev>
In-Reply-To: <253417.rc1319335047@nixpkgs.nixlore.dev>
References: <253417@nixpkgs.nixlore.dev> <253417.rc1319335047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253417#discussion_r1320093609
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natasha/default.nix b/pkgs/development/python-modules/natasha/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, yagry, ipymarkup, pytest, isPy3k, lib }:
> +buildPythonPackage rec {
> +  pname = "natasha";
> +  version = "1.6.0";
> +  format = "setuptools";
> +
> +  disabled = !isPy3k;
> +

Done!
