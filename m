From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Thu, 28 Nov 2024 08:10:36 +0000
Message-ID: <206378.c2505493214@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-2505493214
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-ld doesn't seem to be working for me.
> I'm developing Minecraft Mods with IntelliJ and OpenAL outputs it can't find, pulse, alsa or jack!

Isn't IntelliJ running in a fhsenv? It wouldn't use your host (nix-ld) ld-linux.so in that case

Edit: seems like that's not the case
