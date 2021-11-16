From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] retroarch: 1.8.5 -> 1.9.2
Date: Tue, 16 Nov 2021 23:11:56 +0000
Message-ID: <146295.c970796192@nixpkgs.nixlore.dev>
In-Reply-To: <146295@nixpkgs.nixlore.dev>
References: <146295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146295#issuecomment-970796192
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The cores appear on the retroarch (after doing a retroarch.override { cores = with libretro; [...] }; but I can't them to start a game (they don't appear on the available cores).
> 
> The strange thing is, it seems that the cores are doing something (if I change the cores, only the file formats recognized by that core shows). But once I select a content it doesn't show the core to play.

The issue seems to be the `retroarch` bump. If I use `retroarch` 1.8.5 the cores itself works.
