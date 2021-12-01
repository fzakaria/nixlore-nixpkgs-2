From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Wed, 01 Dec 2021 19:46:18 +0000
Message-ID: <102512.c983997525@nixpkgs.nixlore.dev>
In-Reply-To: <102512@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#issuecomment-983997525
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`decklink` does not build with latest mainline kernel:

`boot.kernelPackages = pkgs.linuxPackages_latest;`

Please exclude `5.15.x`. Link to upstream issue would be perfect.
