From: "baconpaul" <baconpaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Fri, 10 Dec 2021 22:13:38 +0000
Message-ID: <149487.c991339794@nixpkgs.nixlore.dev>
In-Reply-To: <149487@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991339794
X-GitHub-Login: baconpaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you are building the VST3, Standalone and LV2 all from the community LV2 branch
We have applied patches to surge in our repo version which fix core dumps on the standalone which are in juce 6.1.3 (which we haven't certified against), in our surge fork (which we have) but not in the LV2 community.
FYI
