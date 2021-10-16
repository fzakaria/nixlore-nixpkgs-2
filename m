From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: Fix build configuration for riscv64-linux
Date: Sat, 16 Oct 2021 00:16:39 +0000
Message-ID: <141817.c944821077@nixpkgs.nixlore.dev>
In-Reply-To: <141817@nixpkgs.nixlore.dev>
References: <141817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141817#issuecomment-944821077
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns Thanks for testing. It's even worse when building natively, where it would use `linux-generic32` :laughing:

[m844m41m14h9bqx498pigb7q41lqa106-openssl-1.1.1l-bin.txt](https://github.com/NixOS/nixpkgs/files/7356445/logs-for-default-rv64-openssl-generic32-m844m41m14h9bqx498pigb7q41lqa106-openssl-1.1.1l-bin.txt)
