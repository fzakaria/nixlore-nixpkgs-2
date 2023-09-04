From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU support broken in LXC/LXD
Date: Mon, 04 Sep 2023 14:07:44 +0000
Message-ID: <161431.c1705335375@nixpkgs.nixlore.dev>
In-Reply-To: <161431@nixpkgs.nixlore.dev>
References: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431#issuecomment-1705335375
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a while since I last used this, but perhaps `oldAttrs.postPatch` no longer exists? Perhaps change that line to something that is more graceful[^1] like `oldAttrs.postPatch or ""`.

[^1]: https://discourse.nixos.org/t/how-to-gracefully-deal-with-missing-attributes/5407/2
