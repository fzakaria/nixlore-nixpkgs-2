From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Tue, 15 Nov 2022 23:10:15 +0000
Message-ID: <179406.c1315991760@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1315991760
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

either this or #200930 needs to be reverted/fixed, because currently it breaks eval with:
`nixpkgs/pkgs/applications/science/misc/gplates/default.nix:1:1 called with unexpected argument 'python3'`

edit: this does a lot more stuff, didn't really check the diff before commenting. so maybe just revert 8a236e246ab1aceea6e5b181f0d566be6bb3a614
