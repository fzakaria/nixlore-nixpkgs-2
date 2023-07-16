From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fairscale: remove python ref to ninja
Date: Sun, 16 Jul 2023 09:48:51 +0000
Message-ID: <243773.r1531712563@nixpkgs.nixlore.dev>
In-Reply-To: <243773@nixpkgs.nixlore.dev>
References: <243773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243773#pullrequestreview-1531712563
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Can we also change the format to pyproject and add setuptools to nativeBuildInputs?
2. Note that I don't think ninja is even used unless BUILD_CUDA_EXTENSIONS is set to "1" to build CUDA extensions.
