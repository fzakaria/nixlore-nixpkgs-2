From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_production: 525.89.02 -> 525.105.17
Date: Sat, 01 Apr 2023 12:01:38 +0000
Message-ID: <223939.c1492950527@nixpkgs.nixlore.dev>
In-Reply-To: <223939@nixpkgs.nixlore.dev>
References: <223939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223939#issuecomment-1492950527
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the nvidia module to allow per-release overriding of IBT support, in case pre-530 builds add IBT support or nvidia releases a newer driver that somehow breaks IBT support.

Regarding the udev changes the only distro that has packaged this release so far has been gentoo which doesn't bother with udev rules for obvious reasons. It should honestly be handle this in a future PR since it is caused by a change in `runc`, not a change or regression in this driver specifically.
