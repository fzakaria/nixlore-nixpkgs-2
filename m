From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Mon, 22 Aug 2022 12:57:43 +0000
Message-ID: <185866.c1222323173@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1222323173
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for a late reply, I wasn't available for a while.
The only thing I worry about is the availability of the tarball. Are you sure that the tarball for `https://github.com/akinomyoga/ble.sh/releases/download/nightly/ble-nightly-20220729+a22e145.tar.xz` is available after a new nightly version is released?

I want to know why you removed check phase. The check phase is a good way to know `ble.sh` works well with `bash` compiled using Nix. `ble.sh` is tested with GitHub Actions on Ubuntu, but it's not for other environments.
