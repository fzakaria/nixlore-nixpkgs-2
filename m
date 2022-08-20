From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitimage: 0.18.3 -> 0.19.3 + broken packages
Date: Sat, 20 Aug 2022 15:34:42 +0000
Message-ID: <181972.c1221335904@nixpkgs.nixlore.dev>
In-Reply-To: <181972@nixpkgs.nixlore.dev>
References: <181972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181972#issuecomment-1221335904
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Totally missed that `batchgenerators` has been updated in nixpkgs recently and is now apparently compatible with scikit-image 0.19.x, it leaves `imgaug` (and `mask-rcnn` as its reverse dependency). Marking `imgaug` as broken then.
