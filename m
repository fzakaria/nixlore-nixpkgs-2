From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord renders a black window on Wayland
Date: Sat, 18 Nov 2023 11:49:00 +0000
Message-ID: <159267.c1817487180@nixpkgs.nixlore.dev>
In-Reply-To: <159267@nixpkgs.nixlore.dev>
References: <159267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159267#issuecomment-1817487180
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found that
`discord --enable-features=UseOzonePlatform --ozone-platform=wayland --enable-features=WaylandWindowDecorations`
also works on Wayland
