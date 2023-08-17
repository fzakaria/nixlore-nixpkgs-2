From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre: Segmentation fault when dragging books
Date: Thu, 17 Aug 2023 23:57:51 +0000
Message-ID: <249417.c1683131094@nixpkgs.nixlore.dev>
In-Reply-To: <249417@nixpkgs.nixlore.dev>
References: <249417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249417#issuecomment-1683131094
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hmm. Seems to also be freezing up entirely if I try converting a book too. Something's up, but I'm not sure what it is, or if it's my fault.~~

Ok, never mind, it just stopped doing that. I have no idea what's going on.

In addition, the original issue is fixed when forcing xwayland with `QT_QPA_PLATFORM=xcb` so I guess its a wayland thing? Being new to Nix(os), it's hard to tell whether an issue is nix related or the actual program.
