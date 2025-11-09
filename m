From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.nix-daemon: refactor into mkRemoteBuilderDesc
Date: Sun, 09 Nov 2025 15:25:53 +0000
Message-ID: <189837.c3508451683@nixpkgs.nixlore.dev>
In-Reply-To: <189837@nixpkgs.nixlore.dev>
References: <189837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189837#issuecomment-3508451683
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the refacto works but now for my usecase (ability to generate builders as shell variables), the PR is not that helpful. The rest can be done in a second PR.
What I would like to see maybe is have `mkRemoteBuilderDesc` in `lib` ? not sure if that's lib.generators / lib.strings or lib.misc.
