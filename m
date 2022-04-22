From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Fri, 22 Apr 2022 13:18:26 +0000
Message-ID: <169447.c1106507328@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1106507328
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the 7z executable be under the $out/bin/7z? I guess the source code would need to be patched for that.

I just copy that from the AUR package and it works. Do you want to make the 7z command available?

> do you mean cairo and pango?

There are some optional deps for different formats. We also need to install those icons, etc.
