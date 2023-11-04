From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: tests fail
Date: Sat, 04 Nov 2023 22:38:24 +0000
Message-ID: <209157.c1793571343@nixpkgs.nixlore.dev>
In-Reply-To: <209157@nixpkgs.nixlore.dev>
References: <209157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209157#issuecomment-1793571343
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would have been nice to add the output. I get 
`=11;?(B112nvim: src/unix/core.c:147: uv_close: Assertion !uv__is_closing(handle)' failed.` . 
It looks like a widespread issue https://github.com/neovim/neovim/issues/25086 but I dont have the cycles to investigate.
