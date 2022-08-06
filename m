From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: fix Hydra builds for bootstrapTools.mips64el-linux-gnuabin32
Date: Sat, 06 Aug 2022 20:44:45 +0000
Message-ID: <185284.c1207280234@nixpkgs.nixlore.dev>
In-Reply-To: <185284@nixpkgs.nixlore.dev>
References: <185284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185284#issuecomment-1207280234
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the `nix` binary in the example above needs to be built with https://github.com/NixOS/nix/pull/6456 (or else use `--disable-syscall-filters`).
