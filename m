From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: add explicit dependency on aria2
Date: Thu, 16 Mar 2023 19:17:29 +0000
Message-ID: <221196.r1344555793@nixpkgs.nixlore.dev>
In-Reply-To: <221196@nixpkgs.nixlore.dev>
References: <221196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221196#pullrequestreview-1344555793
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I see 5 different instances that this kind of reference fixing is already done in nixpkgs, but there's 4 different naming conventions of the nix-support files between those instances (`depends`, `undetected-runtime-dependencies`, `manual-runtime-dependencies`, `extra-refs`)

It seems `$out/nix-support/depends` is the one that gets used twice, though, so I guess that's the closest we have to a consistent convention for this

I left one nit and otherwise this looks good for merge
