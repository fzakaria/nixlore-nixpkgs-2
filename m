From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Mon, 08 Aug 2022 21:58:35 +0000
Message-ID: <184488.c1208655439@nixpkgs.nixlore.dev>
In-Reply-To: <184488@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#issuecomment-1208655439
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The file dialog not working correctly on some systems is a known "issue". It's because ImHex uses xdg-desktop-portal for it and that's somehow not correctly setup on some systems or doesn't have a frontend available. I don't really know how to fix it either but I'd be interested on a global fix too that I could implement

I can confirm it works with `xdg-desktop-portal-gtk` enabled :+1: Loading patterns also just opens the file dialog in my home directory, instead of the directory where the patterns are located. That said, it already is quite usable the way it is right now.
