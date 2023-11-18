From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sat, 18 Nov 2023 09:38:10 +0000
Message-ID: <238392.c1817457762@nixpkgs.nixlore.dev>
In-Reply-To: <238392@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#issuecomment-1817457762
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...
>
> I tested your package on nixos 23.05. I had to change `wafInstallFlags` to `installFlags` but it still installed into the wrong place! (out/nix/store/.... instead of out/bin/), so I had to tweak it a bit:
> 
> ...

Why did you test against 23.05?
