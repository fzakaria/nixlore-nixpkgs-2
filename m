From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications over-scaled on HiDPI display
Date: Thu, 27 Aug 2020 16:01:33 +0000
Message-ID: <96055.c682040409@nixpkgs.nixlore.dev>
In-Reply-To: <96055@nixpkgs.nixlore.dev>
References: <96055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96055#issuecomment-682040409
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see any overscaling

Actually, I do see some overscaling, but it's not consistent. Some applications seem to be OK, some are underscaled, and some are overscaled. I want to see if this persists in Plasma 5.18; I think that Plasma handles scaling itself and disables Qt auto-scaling, and I wonder if Plasma 5.17 just isn't compatible with Qt 5.14 (which is much newer).
