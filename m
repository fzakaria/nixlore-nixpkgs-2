From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.neovim.configure doesn't work
Date: Sun, 17 Oct 2021 16:56:11 +0000
Message-ID: <141982.c945158513@nixpkgs.nixlore.dev>
In-Reply-To: <141982@nixpkgs.nixlore.dev>
References: <141982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141982#issuecomment-945158513
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

code looks ok. Do you have another neovim installed by home-manager by any chance ? Run
`cat $(readlink -f $(which nvim))` , see if neovim is wrapped with a `-u FILE` call and check that FILE contains `set nu`
