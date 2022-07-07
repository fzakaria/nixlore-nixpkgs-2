From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-07-01
Date: Thu, 07 Jul 2022 09:45:30 +0000
Message-ID: <179844.c1177326808@nixpkgs.nixlore.dev>
In-Reply-To: <179844@nixpkgs.nixlore.dev>
References: <179844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179844#issuecomment-1177326808
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are only smaller regressions remaining now, probably not critical.
- [x] `proj_7` [tests time out now](https://hydra.nixos.org/build/182264910), repeatedly, across platforms and locally for me as well.  Maintainers: @vbgl, @dotlambda.
EDIT: I looked a bit more and posted upstream: https://github.com/OSGeo/PROJ/issues/3254
- [x] `python3Packages.selenium` [regressed](https://hydra.nixos.org/build/182278918), maintainer: @jraygauthier.
