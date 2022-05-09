From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.nbclient: fix tests
Date: Mon, 09 May 2022 21:07:37 +0000
Message-ID: <171712.c1121581970@nixpkgs.nixlore.dev>
In-Reply-To: <171712@nixpkgs.nixlore.dev>
References: <171712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171712#issuecomment-1121581970
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply, I'm seeing the failure on `x86_64-linux` (NixOS):

[nbclient.log](https://github.com/NixOS/nixpkgs/files/8655436/nbclient.log)

I'm using Nix 2.7.0 with flakes: `nix build .#python39Packages.nbclient.passthru.tests.check`

Just to rule out some misunderstanding, the derivation should be `/nix/store/9z6f38ddcrngafxkjid6gz8cqnrn9cr9-python3.9-nbclient-0.6.2.drv`.
