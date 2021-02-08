From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package neovide: a fancy rust neovim GUI
Date: Mon, 08 Feb 2021 15:13:13 +0000
Message-ID: <111972.c775218108@nixpkgs.nixlore.dev>
In-Reply-To: <111972@nixpkgs.nixlore.dev>
References: <111972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111972#issuecomment-775218108
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to remove this error by removing some platform dependant sdl2 commands in cargo.toml. Still blocked on a fontconfig error https://github.com/Kethku/neovide/issues/465
