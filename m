From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: `failed to find suitable GL configuration` when using nix on linux mint
Date: Mon, 08 May 2023 12:20:04 +0000
Message-ID: <230660.c1538269225@nixpkgs.nixlore.dev>
In-Reply-To: <230660@nixpkgs.nixlore.dev>
References: <230660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230660#issuecomment-1538269225
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you checked the one from Nixpkgs? Package would be `glxinfo` or `mesa-demos`.

Indeed, they don't work either :(

Well, I'll close this in favor of the bug you linked. It would be great if a warning were added directly to the manual. Probably countless hours were wasted by others who ran into the same bug and tried to understand what's going on.

Thanks for the quick response @OPNA2608 ! `nixGL` works!
