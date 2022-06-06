From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterlockscreen: wrap with dbus and dunst
Date: Mon, 06 Jun 2022 08:19:00 +0000
Message-ID: <176335.c1147179314@nixpkgs.nixlore.dev>
In-Reply-To: <176335@nixpkgs.nixlore.dev>
References: <176335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176335#issuecomment-1147179314
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads-up as I have installed / configured dunst system-wide it seems to work without it - but it shouldn't be an issue to make it a dependency even Betterlockscreen tries to handle it as optional dependencies (only handling if present)

https://github.com/betterlockscreen/betterlockscreen/blob/next/betterlockscreen#L97
