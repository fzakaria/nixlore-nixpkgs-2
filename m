From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gmic:_3.2.0_=E2=86=92_3.2.1?=
Date: Sun, 19 Feb 2023 13:50:24 +0000
Message-ID: <217086.c1435994589@nixpkgs.nixlore.dev>
In-Reply-To: <217086@nixpkgs.nixlore.dev>
References: <217086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217086#issuecomment-1435994589
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was the person on Matrix. Just the GMIC plugins for GIMP and Krita use gmic-qt (although it seems upstream dropped the Krita plugin so I guess it's just the GIMP plugin now). It's already broken on master so this version bump is not a regression for those and it's also just broken upstream

Fixing those 3 failing packages should not hold up merge for this PR (I'll give more context later but I'm still on mobile)

Edit: See failures for the past several weeks (before gmic itself broke with the cimg update) at https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.gmic-qt.x86_64-linux, https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.gimpPlugins.gmic.x86_64-linux, and https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.gimp-with-plugins.x86_64-linux
