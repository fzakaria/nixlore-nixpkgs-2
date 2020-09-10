From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: cleanup & test
Date: Thu, 10 Sep 2020 06:44:44 +0000
Message-ID: <97613.r485625503@nixpkgs.nixlore.dev>
In-Reply-To: <97613@nixpkgs.nixlore.dev>
References: <97613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97613#pullrequestreview-485625503
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. Maybe this should be 2 commits, though: `verilog: cleanup`, and `verilog: add tests` or something.

---

Result of `nixpkgs-review pr 97613` [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- bluespec
- python27Packages.cocotb
- python37Packages.cocotb
- python38Packages.cocotb

  13 packages built:

- glasgow (python38Packages.glasgow)
- mcy
- python37Packages.glasgow
- python37Packages.nmigen
- python37Packages.nmigen-boards
- python37Packages.nmigen-soc
- python38Packages.nmigen
- python38Packages.nmigen-boards
- python38Packages.nmigen-soc
- symbiyosys
- verilog
- vhd2vl
- yosys

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
