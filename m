From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix succeedOnFailure
Date: Wed, 16 Nov 2022 08:56:16 +0000
Message-ID: <200917.c1316628018@nixpkgs.nixlore.dev>
In-Reply-To: <200917@nixpkgs.nixlore.dev>
References: <200917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200917#issuecomment-1316628018
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 

> Nix does not have a special interpretation of it, and I don't expect Hydra to have it either.

It's true that nix itself does not have any special interpretation, but hydra does. It renders these outputs with a red cross as I'd they failed, but offers downloads in `nix-support/hydra-build-products`.
It is used in release-tools in nixpkgs such as coverageReport.


https://github.com/NixOS/hydra/commit/039d1bed21e6fae4be0d3b532703e084d4a0f23d

Anyway, I couldn't find the test that you added in the most recent hydra evaluation, so it doesn't really matter. 😄

Edit: Just noticed that I didn't look at the staging evaluation, but trunk. 🤔
