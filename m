From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt-6/modules/qtbase: add systemdSupport parameter
Date: Wed, 11 Jan 2023 23:05:50 +0000
Message-ID: <192057.c1379595046@nixpkgs.nixlore.dev>
In-Reply-To: <192057@nixpkgs.nixlore.dev>
References: <192057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192057#issuecomment-1379595046
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Notice that udev is also systemd under the hood, better check if that matters.
> 
> Ah yes, I keep forgetting about that. Such a footgun. Why can't we just call `udev` `udev` anymore...

because udev was merged in to systemd in 2012
