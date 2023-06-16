From: "kchibisov" <kchibisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty does not include glibc in rpath
Date: Fri, 16 Jun 2023 20:56:28 +0000
Message-ID: <219213.c1595309216@nixpkgs.nixlore.dev>
In-Reply-To: <219213@nixpkgs.nixlore.dev>
References: <219213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219213#issuecomment-1595309216
X-GitHub-Login: kchibisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do something like that in my overlay, works in my cases with cross https://git.sr.ht/~kchibisov/nixos-config/tree/main/item/overlay/alacritty.nix#L107 , setting `rpath` will prune the old one according to `readelf`, and I haven't seen much projects doing so, most use `add`.
