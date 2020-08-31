From: "EmilioPeJu" <EmilioPeJu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Mon, 31 Aug 2020 15:57:37 +0000
Message-ID: <96697.c683869004@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#issuecomment-683869004
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, you probably need to add the X11-fonts package folder as the only font-path by using `xset fp= /path/to/x11-fonts-output/share/X11-fonts`, for some reason it doesn't allow to do so with `/run/current-system/sw/share/X11-fonts`, I suspect it doesn't like the fact that `fonts.dir` is a link
