From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ipykernel: 6.25.2 -> 6.27.1
Date: Fri, 15 Sep 2023 12:44:58 +0000
Message-ID: <254751.rc1327238444@nixpkgs.nixlore.dev>
In-Reply-To: <254751.rc1323142677@nixpkgs.nixlore.dev>
References: <254751@nixpkgs.nixlore.dev> <254751.rc1323142677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254751#discussion_r1327238444
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/tests.nix b/pkgs/development/python-modules/ipykernel/tests.nix
> @@ -23,7 +25,10 @@ buildPythonPackage {
>      ipykernel
>      ipyparallel
>      nose

It seems to be broken on the master as well.
To be honest, I don't know what the cause is.
