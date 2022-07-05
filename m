From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Tue, 05 Jul 2022 13:27:40 +0000
Message-ID: <178171.c1175060768@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#issuecomment-1175060768
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, i had the wrong version
must be same as in [pkgs/development/python-modules/gnumake-tokenpool/default.nix](https://github.com/milahu/nixpkgs/blob/qt6-631-debug-qtwebengine-3/pkgs/development/python-modules/gnumake-tokenpool/default.nix)
```
nix-build -E '
let
  pkgs = import <nixpkgs> {};
in
  pkgs.fetchFromGitHub {
    owner = "milahu";
    repo = "gnumake-tokenpool";
    rev = "7eba965adfafa429333dd40d7d920085578185ba";
    sha256 = "PpQ4uNClPCMwVoRWDq7PJmGbRCoaTjwEkyJviYLDqMM=";
  }
'
```
