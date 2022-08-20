From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd warns about `unmerged-usr` on NixOS
Date: Sat, 20 Aug 2022 12:23:30 +0000
Message-ID: <184826.c1221305394@nixpkgs.nixlore.dev>
In-Reply-To: <184826@nixpkgs.nixlore.dev>
References: <184826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184826#issuecomment-1221305394
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can have an option to opt out of these two paths for now. `/usr/bin/env` is an easy one, while `/bin/sh` is required by glibc thus may need some workarounds.
