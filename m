From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Init at 4.14
Date: Thu, 07 Oct 2021 17:29:17 +0000
Message-ID: <128592.rc724389998@nixpkgs.nixlore.dev>
In-Reply-To: <128592.rc723821359@nixpkgs.nixlore.dev>
References: <128592@nixpkgs.nixlore.dev> <128592.rc723821359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128592#discussion_r724389998
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.coreboot.org";
> +    description = "coreboot toolchain";
> +    license = with licenses; [ bsd2 bsd3 gpl2 lgpl2Plus gpl3Plus ];
> +    maintainers = with maintainers; [ felixsinger ];
> +    platforms = platforms.linux;

I was wrong in my analysis. I guess the aarch64 community box already had a build cached. I assumed from the time it took building (not much).

But now I'm extremely confused. The aarch64 community box is not accessible, so I can't check what I did (and it's likely it would have been wiped). Now I get an unceremonious "Platform not supported" on aarch64.

So I guess ignore my comment? I don't know how I got x86_64 binaries on the community box yesterday. (Maybe I did a mistake and wasn't ssh'd as I thought, even?)
