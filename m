From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine: tweak update script; winePackages.stable: 8.0 -> 8.0.1, winePackages.{unstable,staging}: 8.5 -> 8.7
Date: Mon, 24 Apr 2023 14:14:03 +0000
Message-ID: <227785.c1520241168@nixpkgs.nixlore.dev>
In-Reply-To: <227785@nixpkgs.nixlore.dev>
References: <227785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227785#issuecomment-1520241168
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bungled the `nixpkgs-review` on my x86_64-darwin machine, so it’s rerunning. The 8.0.1 changes LGTM.

If you drop 8.6 to wait for 8.7, it seems worth including 2fa8e8d16e82ddbce41698ba3d76b6467460ec15 to facilitate future updates with different Gecko versions.
