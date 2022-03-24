From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyudev: depend on udev instead of systemd
Date: Thu, 24 Mar 2022 08:49:04 +0000
Message-ID: <161012.c1077379895@nixpkgs.nixlore.dev>
In-Reply-To: <161012@nixpkgs.nixlore.dev>
References: <161012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161012#issuecomment-1077379895
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but that is not what this patch does. If you do not hardcode the `libudev` path, the package will fail at runtime, unless you set `LD_LIBRARY_PATH` environment variable appropriately.
