From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux bump default LLVM to 11
Date: Mon, 24 Jan 2022 20:13:27 +0000
Message-ID: <142593.c1020503532@nixpkgs.nixlore.dev>
In-Reply-To: <142593@nixpkgs.nixlore.dev>
References: <142593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142593#issuecomment-1020503532
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ispc failure (and Blender) is fixed now. Zcash was also using an LLVM stdenv but seems to work fine with a GNU stdenv so I'm not sure that's still necessary? @vcunat was so kind as to check that `webkitgtk_4_1` does indeed build, I'm not sure why it failed on Hydra (OOM?).

I believe this means there's no more serious failures so this is ready for review/testing.
