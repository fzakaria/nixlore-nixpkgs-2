From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD random video crash
Date: Sun, 13 Jun 2021 21:39:52 +0000
Message-ID: <126771.c860273772@nixpkgs.nixlore.dev>
In-Reply-To: <126771@nixpkgs.nixlore.dev>
References: <126771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126771#issuecomment-860273772
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, at least Ubuntu folks seem to be able to fix this by using `linux-firmware` of version 1.190.5 https://bugs.launchpad.net/ubuntu/+source/linux-firmware/+bug/1928393

Trying to figure out how to achieve the same on NixOS.

FWIW, reverting 9380cb337c73af4c630e7d6896eec0168aee281f seems to help, but I need to do more testing
