From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpcio: split outputs to remove build protobuf from closure
Date: Mon, 16 Nov 2020 03:33:20 +0000
Message-ID: <103945.c727714475@nixpkgs.nixlore.dev>
In-Reply-To: <103945@nixpkgs.nixlore.dev>
References: <103945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103945#issuecomment-727714475
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.grpcio python3Packages.grpcio-tools pkgsCross.aarch64-multiplatform.python3Packages.grpcio pkgsCross.aarch64-multiplatform.python3Packages.grpcio-tools
