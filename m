From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Wed, 19 Oct 2022 18:08:42 +0000
Message-ID: <196624.c1284390932@nixpkgs.nixlore.dev>
In-Reply-To: <196624@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#issuecomment-1284390932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no need for removing `polymc` and replacing it in my opinion, marking it as insecure is sufficient. We don't want to patronize our users, we just want to make them aware of the situation. It is up to them whether they trust the remaining developers and want to continue `polymc` or not.

MultiMC, PolyMC and PrismLauncher all utilize a meta data server so that the clients know which jar files to download. This is basically RCE by design. The sole last developer that kicked all other developers from everything, so far also attracted attention by having a domestic terrorism manifest in his Steam bio. Also the majority of active developers moved to PrismLauncher as a consqeuence of this hostile takeover which makes this more or less a rename of PolyMC.
