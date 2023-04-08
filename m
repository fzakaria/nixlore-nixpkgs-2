From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnott: 1.3.0 -> 1.4.0
Date: Sat, 08 Apr 2023 14:50:19 +0000
Message-ID: <225224.c1500906547@nixpkgs.nixlore.dev>
In-Reply-To: <225224@nixpkgs.nixlore.dev>
References: <225224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225224#issuecomment-1500906547
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I first added and subsequently updated fnott, I admittedly did not notice that the vendored nanosvg was under a different license(carelessness on my part). That being said, I am also not familiar with licensing and copyright and the impacts of the source being mixed-licensed (perhaps someone more knowledgeable in this area can chime in), but I think listing the Zlib license as per Nick's suggestion would be the appropriate step here to transparently communicate that the source is mixed-licensed. As a precedent, this is already the case for fuzzel which optionally depends on nanosvg.
