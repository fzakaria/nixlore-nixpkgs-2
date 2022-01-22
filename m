From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] rustc: add patch for CVE-2022-21658
Date: Sat, 22 Jan 2022 02:11:03 +0000
Message-ID: <155880.c1019017322@nixpkgs.nixlore.dev>
In-Reply-To: <155880@nixpkgs.nixlore.dev>
References: <155880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155880#issuecomment-1019017322
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again `staging-21.11` appears broken on a vim plugin, so tested cherry-picked back to `release-21.11`. Built `ion` `bacon` `wrangler` `rslint` on macos 10.15, `cloud-hypervisor` `fishnet` `matrix-conduit` `ion` `bacon` `wrangler` `rslint` `wasmer` on nixos x86_64.
