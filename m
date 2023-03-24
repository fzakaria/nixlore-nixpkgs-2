From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: 2022.5 -> 2023.1
Date: Fri, 24 Mar 2023 20:54:00 +0000
Message-ID: <218231.c1483393815@nixpkgs.nixlore.dev>
In-Reply-To: <218231@nixpkgs.nixlore.dev>
References: <218231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218231#issuecomment-1483393815
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I believe this change completely broke the Mullvad VPN GUI. `mullvad` and `mullvad-vpn` packages need to be kept in sync with one another, to not cause this issue. Apparently their GUI checks the daemon version, and if they don't match, won't let you connect.
