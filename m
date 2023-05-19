From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim module: Filetype seems detected by filetype.lua but is not applied
Date: Fri, 19 May 2023 15:31:27 +0000
Message-ID: <230649.c1554758672@nixpkgs.nixlore.dev>
In-Reply-To: <230649@nixpkgs.nixlore.dev>
References: <230649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230649#issuecomment-1554758672
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the issue can be reproduced without using NixOS.
So this might not be NixOS specific after all, see https://github.com/neovim/neovim/issues/23522#issuecomment-1554414133.

I was unable to reproduce the issue in a more "debugger friendly" environment but the issue is still occurring with `home-manager`.
