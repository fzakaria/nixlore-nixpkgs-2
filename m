From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: wrapper improvements
Date: Mon, 01 Nov 2021 22:32:11 +0000
Message-ID: <144134.c956766974@nixpkgs.nixlore.dev>
In-Reply-To: <144134@nixpkgs.nixlore.dev>
References: <144134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144134#issuecomment-956766974
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--clean` is typically something you would enable at runtime so it's weird to enable it at buildtime, better not wrapping neovim then ? 
Your usecase may be better served by home-manager where the wrapping is minimal, so `nvim --clean` works out of the box.
