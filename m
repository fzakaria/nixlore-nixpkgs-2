From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.defcon: 0.8.1 -> 0.9.0
Date: Wed, 18 Aug 2021 13:12:23 +0000
Message-ID: <134653.c901104001@nixpkgs.nixlore.dev>
In-Reply-To: <134653@nixpkgs.nixlore.dev>
References: <134653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134653#issuecomment-901104001
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be risky, https://github.com/robotools/defcon/commit/2624bd51346236e2caa80b62280978896b8afe59 updates the lower bound on `fonttools` to 4.22.0 which we can't update to yet (afdko doesn't support that). OTOH seems like everything builds fine, may be working, but untested upstream.
