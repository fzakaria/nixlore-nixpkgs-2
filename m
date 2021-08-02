From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim master crashes when spawning a process from libuv
Date: Mon, 02 Aug 2021 16:48:55 +0000
Message-ID: <132433.c891174967@nixpkgs.nixlore.dev>
In-Reply-To: <132433@nixpkgs.nixlore.dev>
References: <132433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132433#issuecomment-891174967
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing to see here folks... An `objdump -p` revealed that I apparently had another version of libuv installed on my system and Neovim was being linked against that instead of the Nix version. Hopefully I didn't waste anyone else's time but my own :)
