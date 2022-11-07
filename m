From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter is incompatible with some of the treesitter grammars
Date: Mon, 07 Nov 2022 08:56:07 +0000
Message-ID: <147420.c1305283748@nixpkgs.nixlore.dev>
In-Reply-To: <147420@nixpkgs.nixlore.dev>
References: <147420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147420#issuecomment-1305283748
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure whether this fits in here, but I got an incompatible treesitter in nvim (for Rust) between d40fea9aeb8840fea0d377baa4b38e39b9582458..3bacde6273b09a21a8ccfba15586fb165078fb62 (unstable). Bash treesitter is also incompatible in both versions.

Reverted back to the former version of unstable for now, which is... inconvenient of course.
