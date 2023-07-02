From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: enable building on Darwin and aarch64-linux
Date: Sun, 02 Jul 2023 04:24:02 +0000
Message-ID: <194544.c1616351339@nixpkgs.nixlore.dev>
In-Reply-To: <194544@nixpkgs.nixlore.dev>
References: <194544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194544#issuecomment-1616351339
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having trouble running the tests on aarch64-linux. I tried building the tests using `nix-build -A nixosTests.peertube` but no `result` symlink is generated. I don't know if it's because I am already in a VM (using `darwin.builder`) or not. Does anyone else have an aarch64-linux who can try out running the tests?
