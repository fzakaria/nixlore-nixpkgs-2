From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Mon, 16 Oct 2023 20:02:25 +0000
Message-ID: <260745.c1765185251@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1765185251
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Cryolitia The original commit sets `onnxruntime_CUDNN_HOME` to `${cudaPackages.cudnn}`, currently it's `{cuda-redist}`. Either of those should be sufficient, yes?

Thank you for the offer with the build machine! I don't think I need it at the moment. In any case, don't think I'll find time to work on this PR until the weekend.
