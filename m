From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: blank window
Date: Tue, 07 Sep 2021 15:23:42 +0000
Message-ID: <136992.c914403178@nixpkgs.nixlore.dev>
In-Reply-To: <136992@nixpkgs.nixlore.dev>
References: <136992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136992#issuecomment-914403178
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras can you try changing `${electron}` to `${electron_13}` here:

https://github.com/NixOS/nixpkgs/blob/bc06c93905f60a82d6ebbb78f78cf289257860cc/pkgs/applications/misc/obsidian/default.nix#L47

and also on line 1 of the same file?

If that does not help, can you try electron_12, etc? 

We need to pin the correct version number because now we are always on the latest electron, which is not good for binary builds like this one.
