From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Thu, 04 May 2023 21:34:21 +0000
Message-ID: <227914.rc1185540428@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.1e88aa259497@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.1e88aa259497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1185540428
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix

can any parallelization be done here with the `compile` calls because currently the build takes 8m 27s

maybe https://stackoverflow.com/a/880864
