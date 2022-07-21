From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: improve configure options
Date: Thu, 21 Jul 2022 12:21:58 +0000
Message-ID: <182281.c1191417672@nixpkgs.nixlore.dev>
In-Reply-To: <182281@nixpkgs.nixlore.dev>
References: <182281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182281#issuecomment-1191417672
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I would prefer going all the way up to 4.4 just like Arch Linux does, but that decision should require more thorough considerations. Arch Linux is normally used as an distribution that runs on it's own, while nixpkgs serves more than NixOS itself. For reference, ubuntu, arguably the most widely used distribution for containers, is also on 3.2: https://git.launchpad.net/~ubuntu-core-dev/ubuntu/+source/glibc/tree/debian/sysdeps/linux.mk
