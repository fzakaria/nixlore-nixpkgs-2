From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-5217 (libvpx heap buffer overflow) tracking
Date: Fri, 29 Sep 2023 17:00:27 +0000
Message-ID: <258048.c1741217036@nixpkgs.nixlore.dev>
In-Reply-To: <258048@nixpkgs.nixlore.dev>
References: <258048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258048#issuecomment-1741217036
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `threema-desktop` (I'm the maintainer), there was a similar issue (https://github.com/NixOS/nixpkgs/issues/254798) that asked to remove `lib/threema/threema-web`, but as this package is using the bundled electron, it wasn't necessary to keep tracking.

Still I have this PR open that removes that component https://github.com/NixOS/nixpkgs/pull/255899
