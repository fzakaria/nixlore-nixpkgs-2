From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.9 -> 1.13.8
Date: Tue, 10 May 2022 13:05:37 +0000
Message-ID: <171583.c1122363606@nixpkgs.nixlore.dev>
In-Reply-To: <171583@nixpkgs.nixlore.dev>
References: <171583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171583#issuecomment-1122363606
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that since [lwindolf/liferea@ab84955](https://github.com/lwindolf/liferea/commit/ab849555164bc3a6a287bd6a88ad5f83633efe8f) fribidi is required, although for some reason liferea build process doesn't error on missing header.

Probably it is automatically found because it is propagated from other dependencies. I see that [`gtk3` propagates `fribidi`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gtk/3.x.nix#L128).
