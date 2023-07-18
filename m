From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 00:59:36 +0000
Message-ID: <235024.rc1266055845@nixpkgs.nixlore.dev>
In-Reply-To: <235024.r1533921942@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.r1533921942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266055845
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tclap-1.2/default.nix b/pkgs/development/libraries/tclap-1.2/default.nix

the usual pattern here to is have a single directory `tclap` with files eg `tclap/1.2.nix`, etc.

also why maintain two versions here? is 1.4 strictly necessary? if so, why not update tclap?
