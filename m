From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Thu, 11 Jan 2024 09:46:51 +0000
Message-ID: <260745.rc1448575764@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1448575764
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

If we let cudaSupport be an option to onnxruntime, will the user who wants to use onnxruntime-gpu need to compile the whole thing or a compiled version will exist in hydra?
If the answer is the former, considering the ressources needed to compile, to have a separated top-level onnxruntime-gpu item would be preferable.
