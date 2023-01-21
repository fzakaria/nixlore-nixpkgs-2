From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Sat, 21 Jan 2023 17:30:45 +0000
Message-ID: <211672.c1399294577@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1399294577
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched it over to variable fonts where possible and the ones were not I used otf fonts with the only exception being Noto Sans Math which only has a ttf font, also removed noto-fonts-extra as all weights are included in the variable font and the ones that don't have a variable font only have the regular versions.
