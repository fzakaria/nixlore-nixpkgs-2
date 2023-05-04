From: "ovitente" <ovitente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Thu, 04 May 2023 22:02:18 +0000
Message-ID: <221035.c1535465909@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1535465909
X-GitHub-Login: ovitente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have lenovo legion 7 pro with intel and nvidia rtx4080.
And before i found and read this issue - i was not able to make any graphic system work on this kernel and latest nvidia drivers.

I was desperate, but this `boot.kernelPackages = pkgs.linuxPackages_6_1;` worked for me, and now i see lightdm. Thank you!
