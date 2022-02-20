From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: only run iso and boot tests on stable branch
Date: Sun, 20 Feb 2022 14:48:12 +0000
Message-ID: <161070.c1046254040@nixpkgs.nixlore.dev>
In-Reply-To: <161070@nixpkgs.nixlore.dev>
References: <161070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161070#issuecomment-1046254040
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The downside of this kind of change is that those issues will be handled later in the release cycle and could accumulate due to it not being solved along with the development of the new version.

Indeed. I cannot determine where such balance must lay, as I haven't been heavily involved in the release process. I do know that in the past the boot tests were 'flaky' (at least in the past) and that ISO generation is heavy on load and resources. If the balance is off, then feel free to close this.
