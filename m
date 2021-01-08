From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Fri, 08 Jan 2021 21:20:25 +0000
Message-ID: <97883.c757003602@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-757003602
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, so is it the kernel command-line that fixes the issue, and not changing the u-boot version?
> 
> (I really don't know what is going on here. And I cannot reproduce and test due to _some_ difference in setups.)

It's both. `u-boot-2020.10` is broken and that kernel command-line is required to boot.
