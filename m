From: "Jegp" <Jegp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom-us renders a black screen on Wayland
Date: Sat, 18 Feb 2023 14:20:31 +0000
Message-ID: <183657.c1435687433@nixpkgs.nixlore.dev>
In-Reply-To: <183657@nixpkgs.nixlore.dev>
References: <183657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183657#issuecomment-1435687433
X-GitHub-Login: Jegp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting the following error if I pull the latest repo (master branch) and run `nix-shell -p zoom -I ./nixpkgs`:
`INTERPRETER PANIC - Unable to load font -*-helvetica-medium-r-*-*-14-*-*-*-*-*-*-* or fall back to 8x13 (PC = #0)`
I only just tried to run the command, but I can debug it more extensively later. Do you happen to have any input/ideas on what could be the problem?

Thanks for helping out @SebTM btw, I really appreciate it.
