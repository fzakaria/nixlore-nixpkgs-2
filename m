From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3.pyinstaller
Date: Wed, 05 Jun 2024 04:41:11 +0000
Message-ID: <249327.c2148841603@nixpkgs.nixlore.dev>
In-Reply-To: <249327@nixpkgs.nixlore.dev>
References: <249327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249327#issuecomment-2148841603
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also love to figure out how to build pyinstaller projects as a nix derivation

I believe you're looking for [`buildPythonApplication`](https://nixos.org/manual/nixpkgs/unstable/#buildpythonapplication-function)?

This issue is requesting to package `pyinstaller` itself and not packaging projects using `pyinstaller`.
