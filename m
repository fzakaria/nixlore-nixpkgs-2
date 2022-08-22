From: "tars0x9752" <tars0x9752@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Mon, 22 Aug 2022 14:11:22 +0000
Message-ID: <185866.c1222418537@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1222418537
X-GitHub-Login: tars0x9752
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply! No need to be sorry. :) 

From what I understand, the contents of `ble-nightly.tar.xz` is kept updated for every nightly build, But `ble-${{ env.blesh_build_pkgver }}.tar.xz` is a permalink and it will not change.

> source code: https://github.com/akinomyoga/ble.sh/blob/a22e14578bb4664ee20fb9e32d1086f386b9853b/.github/workflows/build.yml#L28

So, If I'm not mistaken, the link `https://github.com/akinomyoga/ble.sh/releases/download/nightly/ble-nightly-20220729+a22e145.tar.xz` here is a permalink and will not be updated even if a new nightly version is released.

Sorry, I don't remember why I removed check phase here...(maybe a mistake.) I'll put it back anyway.

I'm still new to nixpkgs contributions, so let me know if there's anything weird or missing!
