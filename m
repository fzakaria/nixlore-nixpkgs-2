From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 14 Oct 2023 15:58:08 +0000
Message-ID: <260745.c1762995362@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1762995362
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela Thank you for the quick and thorough review! I pushed a new commit addressing all your comments.

@Cryolitia Yes, the build gets quite big - it peaks at ~30GB RAM and ~10GB swap for me, which makes the constant rebuilds very unpleasant. Not sure I understand the the referenced AUR package, setting `CUDNN_HOME` to `/usr` didn't work for me; CMake does some checks against `RPATH` as part of the install phase.
