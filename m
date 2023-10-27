From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Fri, 27 Oct 2023 18:56:50 +0000
Message-ID: <260745.c1783370154@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1783370154
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beware that by default the Nix build environment disallows access to GPUs, so running GPU-enabled tests in `checkPhase` is not currently possible. https://github.com/NixOS/nixpkgs/pull/256230 is a possible solution pioneered by the inimitable @SomeoneSerge, but is not yet merged.
