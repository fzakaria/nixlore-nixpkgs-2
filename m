From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conftest inside of a 'nix builld' is coredumping.
Date: Mon, 24 Jan 2022 22:54:52 +0000
Message-ID: <154938.c1020631320@nixpkgs.nixlore.dev>
In-Reply-To: <154938@nixpkgs.nixlore.dev>
References: <154938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154938#issuecomment-1020631320
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing debug, thanks for taking the time to get to the bottom of this.  However maybe my idea of fine and the developers idea of fine maybe different. I wonder if it's down to a memory layout to recreate it, i.e. when you add  NIX_CC_WRAPPER_TARGET_HOST , the memory layout is slightly different that triggers it? 

Seems minor, but annoying especially add noise to the logs... 

https://tenor.com/view/everything-is-fine-dont-look-up-gif-24325668
