From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambootracker: 0.6.0 -> 0.6.1
Date: Mon, 06 Feb 2023 16:43:24 +0000
Message-ID: <214913.c1419390037@nixpkgs.nixlore.dev>
In-Reply-To: <214913@nixpkgs.nixlore.dev>
References: <214913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214913#issuecomment-1419390037
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also cannot launch `ptcollab` or `neovim-qt` on master ([0406afa](https://github.com/NixOS/nixpkgs/commit/0406afa8c713de794aa2fb5d42834ec9b2b1e8e0)) anymore, same error. My channel is at [293a28d](https://github.com/NixOS/nixpkgs/commit/293a28df6d7ff3dec1e61e37cc4ee6e6c0fb0847) and all 3 applications work there.

The regression came from #210062, which was fairly recent. I'm also having build failures in other packages, and I once thought of overriding stdenv globally in Qt 5, as was done for Qt 6, but I'm not able to rebuild everything on my own machine.
