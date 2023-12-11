From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Mon, 11 Dec 2023 10:48:39 +0000
Message-ID: <253764.c1849814623@nixpkgs.nixlore.dev>
In-Reply-To: <253764@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#issuecomment-1849814623
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thillux: I figured the file with the systemd sysctls is only installed if systemd-coredump is enabled. So if you turn that off it breaks ping. I opened #273510 to fix this.
