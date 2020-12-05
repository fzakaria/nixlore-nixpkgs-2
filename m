From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Sat, 05 Dec 2020 14:28:03 +0000
Message-ID: <105709.c739257721@nixpkgs.nixlore.dev>
In-Reply-To: <105709@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#issuecomment-739257721
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I'm not sure if this package is useful in nixpkgs, it looks like a tests set, right? Or does it ship architectures details used for synthesis?

All the files in share/symbiflow/arch are used during synthesis, I'm not sure if you can't do synthesis without them or they're just there for time/space trade-offs or optimizations.
