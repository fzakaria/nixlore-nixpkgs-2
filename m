From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8812au: 5.9.3.2.20210427 -> 5.15.6.20210629
Date: Thu, 25 Aug 2022 12:37:44 +0000
Message-ID: <182177.c1227201647@nixpkgs.nixlore.dev>
In-Reply-To: <182177@nixpkgs.nixlore.dev>
References: <182177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182177#issuecomment-1227201647
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fortuneteller2k can you bump this one again?
Also, maybe suffix the version with latest commit date `"${kernel.version}-5.13.6.20210629.20220822"`.
Can you check if `kernel.isHardened` was to restrict it from `linux_5_4_hardened`, or if it indeed fails for all hardened kernels?
