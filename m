From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openssl_legacy: init and use
Date: Mon, 21 Nov 2022 08:25:59 +0000
Message-ID: <202126.c1321681405@nixpkgs.nixlore.dev>
In-Reply-To: <202126@nixpkgs.nixlore.dev>
References: <202126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202126#issuecomment-1321681405
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can catch this amount of rebuilds before branch-off, unless `@mweinelt` is OK with delaying it by a few days.  (`*-darwin` stdenvs get rebuilt)  Of course, that still doesn't prevent it from getting staged for both 21.11 and unstable.
