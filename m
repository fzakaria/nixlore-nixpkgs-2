From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] librsvg: fix darwin build
Date: Sun, 31 Oct 2021 09:31:22 +0000
Message-ID: <143945.c955666530@nixpkgs.nixlore.dev>
In-Reply-To: <143945@nixpkgs.nixlore.dev>
References: <143945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143945#issuecomment-955666530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, you checked `x86_64-darwin`?  There librsvg didn't build on Hydra because of a dependency: https://hydra.nixos.org/build/156658115   Either way, I hope this PR (also) solves the `aarch64-darwin` build.
