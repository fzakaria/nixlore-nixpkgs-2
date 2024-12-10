From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging requests: katrain
Date: Tue, 10 Dec 2024 11:03:37 +0000
Message-ID: <192546.c2531250220@nixpkgs.nixlore.dev>
In-Reply-To: <192546@nixpkgs.nixlore.dev>
References: <192546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192546#issuecomment-2531250220
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need poetry2nix to build this - just build it like any other Python package with `poetry-core` added to build-system dependencies
