From: "Nemo157" <Nemo157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Tue, 08 Dec 2020 21:09:41 +0000
Message-ID: <105674.c741035994@nixpkgs.nixlore.dev>
In-Reply-To: <105674@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#issuecomment-741035994
X-GitHub-Login: Nemo157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. as mentioned by @adisbladis, the usage of unstable features in the proxy. I was able to hack around this by using `RUSTC_BOOTSTRAP`, but I'm not sure if that's considered acceptable or not....

The unstable features used are _very_ unstable (as in may cause UB on some versions of the compiler), I would be wary of attempting to compile a package using anything other than the exact nightly compiler specified in the `rust-toolchain`.
