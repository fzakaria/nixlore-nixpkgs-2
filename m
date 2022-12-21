From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yubioath-flutter` creates a `desktop` entry on `~/.local/share/applications` at build time
Date: Wed, 21 Dec 2022 03:20:44 +0000
Message-ID: <206532.c1360803917@nixpkgs.nixlore.dev>
In-Reply-To: <206532@nixpkgs.nixlore.dev>
References: <206532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206532#issuecomment-1360803917
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I have tried reproducing it again for the last few days myself with no success... Initially, I installed it via `home-manager` and it was available as a broken desktop item on my KDE Desktop search, now I have tried rebuilding it multiple times under different conditions and garbage collecting to force a new result on the store and none of these lead to a desktop item... I might play around with this at another time to see what really happened but for now I am gonna blame this as a fluke caused by my DE.
