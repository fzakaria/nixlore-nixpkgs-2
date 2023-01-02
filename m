From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Mon, 02 Jan 2023 03:08:50 +0000
Message-ID: <144452.c1368624253@nixpkgs.nixlore.dev>
In-Reply-To: <144452@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#issuecomment-1368624253
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ESP32-S3` has 2 CPU architectures (Xtensa and RISC-V) and it needs two GCC toolchains simultaneously.
This does not fit well into the current concept of cross-compiling in Nixpkgs
