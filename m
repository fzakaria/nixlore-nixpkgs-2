From: "stnby" <stnby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iodine: unstable-2019-09-27 -> 0.8.0
Date: Wed, 26 Apr 2023 15:28:08 +0000
Message-ID: <227781.c1523617185@nixpkgs.nixlore.dev>
In-Reply-To: <227781@nixpkgs.nixlore.dev>
References: <227781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227781#issuecomment-1523617185
X-GitHub-Login: stnby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure `patchPhase` should be updated as well. Newer versions of iodine seem to use `ROUTEPATH` definition.
https://github.com/yarrick/iodine/blob/607b9d3be12341d4b0a8e25990e2b4a6240346ae/src/tun.c#L43
