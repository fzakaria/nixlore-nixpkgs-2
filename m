From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Fri, 16 Feb 2024 11:43:24 +0000
Message-ID: <260745.rc1492347946@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1489567276@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1489567276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1492347946
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix

- I actually don't remember if Ofborg was green before
- The failures seem specific to Darwin, I personally wouldn't mind merging with `broken = isDarwin` and opening an issue to track the failure. I suspect that other people might, onnxruntime is an upstream dependency to a lot of stuff =\
  - aarch64-darwin broken on master: https://hydra.nixos.org/job/nixpkgs/trunk/onnxruntime.aarch64-darwin, https://hydra.nixos.org/build/249017526
  - x86_64-darwin was healthy though: https://hydra.nixos.org/build/249092767
