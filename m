From: "ryanswrt" <ryanswrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: fix missing gschema settings
Date: Tue, 12 Jan 2021 14:01:08 +0000
Message-ID: <106711.c758673604@nixpkgs.nixlore.dev>
In-Reply-To: <106711@nixpkgs.nixlore.dev>
References: <106711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106711#issuecomment-758673604
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @TheAncientGoat [this](https://github.com/NixOS/nixpkgs/pull/104668/files#diff-79504e99066ccb817007c83ef128705bf2aa35fc97dee10e57d3241f61b364a5R27) actually fixed it for me.

If I'm not mistaken, that's what the wrapGAppsHook essentially does according to the discussion here https://github.com/NixOS/nixpkgs/issues/89089#issuecomment-649151165 (and my fix worked - at least for me)

Not sure if the one approach is better than the other, but as there hasn't been any activity on the issue https://github.com/NixOS/nixpkgs/issues/106733 - not sure if I can push this one over the line
