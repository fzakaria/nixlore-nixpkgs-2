From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect fails to build on aarch64-darwin
Date: Sun, 23 Jan 2022 16:07:41 +0000
Message-ID: <152667.c1019515843@nixpkgs.nixlore.dev>
In-Reply-To: <152667@nixpkgs.nixlore.dev>
References: <152667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152667#issuecomment-1019515843
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, "somewhere around" merging that PR, libredirect builds regressed on Hydra for aarch64-darwin.  Links: https://github.com/NixOS/nixpkgs/pull/154708#issuecomment-1019514934

In particular, it seems OK on master and 21.11 recently (those don't contain that PR yet):
- https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/libredirect.aarch64-darwin
- https://hydra.nixos.org/job/nixpkgs/nixpkgs-21.11-darwin/libredirect.aarch64-darwin

(I'm just pinging people; I know too little about the platform and can't work on this.)
