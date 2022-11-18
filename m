From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rdkit: 2022.03.5 -> 2022.09.1
Date: Fri, 18 Nov 2022 06:35:01 +0000
Message-ID: <201735.rc1026073314@nixpkgs.nixlore.dev>
In-Reply-To: <201735.patch.af13f1dd9e39@nixpkgs.nixlore.dev>
References: <201735@nixpkgs.nixlore.dev> <201735.patch.af13f1dd9e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201735#discussion_r1026073314
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -19,28 +19,29 @@
> [...]
> +      hash = "sha256-QMnc5RyHlY3giw9QmrkGntiA+Srs7OhCIKs9GGo5DfQ=";
>      };
>      freesasa = fetchFromGitHub {
>        owner = "mittinatten";
>        repo = "freesasa";
> -      rev = "2.1.1";
> -      sha256 = "sha256-fUJvLDTVhpBWl9MavZwp0kAO5Df1QuHEKqe20CXNfcg=";
> +      rev = "2.0.3";

Note: downgrade to version specified in https://github.com/rdkit/rdkit/blob/Release_2022_09_1/External/FreeSASA/CMakeLists.txt#L15
