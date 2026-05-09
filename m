From: "jacks0n9" <jacks0n9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Sat, 09 May 2026 22:48:34 +0000
Message-ID: <206378.c4413885814@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-4413885814
X-GitHub-Login: jacks0n9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in my case, this issue only applies past minecraft version 1.20.1. after that version, they updated lwjgl from 3.3.1 to 3.3.2 in which it always fails to initialize the default audio device. also in this lwjgl update they updated openal: https://github.com/LWJGL/lwjgl3/blob/master/doc/notes/3.3.2.md. it's bizarre because it does this even after i install pulse with nix-ld and in my minimal test program, the only way i could get this to work was to set LD_LIBRARY_PATH=$NIX_LD_LIBRARY_PATH when running java.
the aoss wrapper program method does not work for me and the audio continues to not work
