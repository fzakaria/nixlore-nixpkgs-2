From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim 0.5.0 fails to build
Date: Sat, 02 Oct 2021 17:47:49 +0000
Message-ID: <137829.c932791920@nixpkgs.nixlore.dev>
In-Reply-To: <137829@nixpkgs.nixlore.dev>
References: <137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137829#issuecomment-932791920
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer if we adopted neovim / neovim-wrapped rather neovim-unwrapped / neovim to avoid that (but unlikely to happen due to backwards compatibility and all). Also the module could check whether package is wrapped or not.
