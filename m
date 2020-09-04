From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: make generate-id deterministic
Date: Fri, 04 Sep 2020 16:53:02 +0000
Message-ID: <97135.c687266458@nixpkgs.nixlore.dev>
In-Reply-To: <97135@nixpkgs.nixlore.dev>
References: <97135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97135#issuecomment-687266458
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think I will close that one because apparently Debian patch has bugs :(

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=902051

I think should be dealt with (at least for NixOS manual) by https://github.com/NixOS/rfcs/pull/72. This bug also affects wayland on r13y.com from what I can tell as it's also using Docbook.
