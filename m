From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 25 Apr 2023 12:29:17 +0000
Message-ID: <227420.c1521706588@nixpkgs.nixlore.dev>
In-Reply-To: <227420@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#issuecomment-1521706588
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could not load library libcudnn_ops_infer.so.8. Error: libcudnn_ops_infer.so.8: cannot open shared object file: No such file or directory

We have to choose, again, between copy-pasting https://github.com/NixOS/nixpkgs/commit/510e2ccd97f7fe392ebfc80212d4e78fcfdd06d1#diff-9b6f03714fcb7e3e19ce74b9d3f35e478670b94e5d225ac776f4135c5b11f7b9R94 or forcing torch-bin to use `cudaPackages.cudnn` which has already been patched
