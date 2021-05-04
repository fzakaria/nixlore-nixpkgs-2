From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to build with pynvim-0.4.3
Date: Tue, 04 May 2021 00:18:02 +0000
Message-ID: <121438.c831613368@nixpkgs.nixlore.dev>
In-Reply-To: <121438@nixpkgs.nixlore.dev>
References: <121438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121438#issuecomment-831613368
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm not sure there, maybe try replacing `wrapNeovimUnstable` in the overlay with `neovim-unwrapped` or just `neovim`.
