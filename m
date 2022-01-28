From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Show more info in the generation chooser
Date: Fri, 28 Jan 2022 10:01:31 +0000
Message-ID: <156752.c1024060570@nixpkgs.nixlore.dev>
In-Reply-To: <156752@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752#issuecomment-1024060570
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the fallback thing as suggested and changed the text to match Robert's suggestion.

The regex is more open than the one that was recommended because it turns out the `LOCALVERSION` is also part of the package name.
Since the whole store path regexing approach is seems a bit fragile, I opted to do the fallback thing with the modules anyway, preferring the version that comes from the modules directory.
