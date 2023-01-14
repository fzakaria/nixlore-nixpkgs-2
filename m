From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia-X11 build fails on 22.05 with kernel 6.0
Date: Sat, 14 Jan 2023 08:41:49 +0000
Message-ID: <195654.c1382693000@nixpkgs.nixlore.dev>
In-Reply-To: <195654@nixpkgs.nixlore.dev>
References: <195654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195654#issuecomment-1382693000
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we close this, as support of 22.05 ended with year 2022.

BTW, I think you'll often get breakages when combining the nvidia drivers with `linuxPackages_latest`.  The upstream just doesn't fix compatibility so fast.
