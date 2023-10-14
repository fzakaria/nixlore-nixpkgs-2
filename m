From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 14 Oct 2023 16:22:26 +0000
Message-ID: <260745.c1763032110@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1763032110
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set `CUDNN_HOME` to `${cudaPackages.cudnn}`, where it actually exists in Nix

I think it's considerable to add `requiredSystemFeatures = lib.optional cudaSupport [ "big-parallel"];`
