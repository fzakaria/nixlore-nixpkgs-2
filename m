From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-music-tui: init at v0.1.2
Date: Sat, 26 Dec 2020 18:51:01 +0000
Message-ID: <107560.c751385306@nixpkgs.nixlore.dev>
In-Reply-To: <107560@nixpkgs.nixlore.dev>
References: <107560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107560#issuecomment-751385306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 107560` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> > 1 package marked as broken and skipped:
> > 
> > * netease-music-tui
> 
> Should I remove darwin from platforms? The package supports it, but I haven't device to test it.

This simply means it can't be build on darwin because I think alsa is not available on there.
