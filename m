From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rdkit: 2022.03.5 -> 2022.09.1
Date: Fri, 18 Nov 2022 06:21:48 +0000
Message-ID: <201735.rc1026064812@nixpkgs.nixlore.dev>
In-Reply-To: <201735.patch.af13f1dd9e39@nixpkgs.nixlore.dev>
References: <201735@nixpkgs.nixlore.dev> <201735.patch.af13f1dd9e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201735#discussion_r1026064812
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -19,28 +19,29 @@
> [...]
> -      url = "http://sourceforge.net/projects/avalontoolkit/files/AvalonToolkit_1.2/AvalonToolkit_1.2.0.source.tar";
> -      sha256 = "0nhxfxckb5a5qs0g148f55yarhncqjgjzcvdskkv9rxi2nrs7160";
> -      stripRoot = false;
> +    avalon = fetchFromGitHub {
> +      owner = "rohdebe1";
> +      repo = "ava-formake";
> +      rev = "AvalonToolkit_2.0.2";
> +      hash = "sha256-YI39OknHiSyArNGqRKrSVzEJnFc1xJ0W3UcTZrTKeME=";

Upstream changed to fetch from github: https://github.com/rdkit/rdkit/blob/Release_2022_09_1/External/AvalonTools/CMakeLists.txt#L25
