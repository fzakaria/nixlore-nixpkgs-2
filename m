From: "justin-sleep" <justin-sleep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build in Cherryview pinctrl driver
Date: Fri, 29 Oct 2021 18:07:21 +0000
Message-ID: <143252.c954944579@nixpkgs.nixlore.dev>
In-Reply-To: <143252@nixpkgs.nixlore.dev>
References: <143252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143252#issuecomment-954944579
X-GitHub-Login: justin-sleep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the MMC errors are likely related to the pinctrl driver. After booting from an Arch Linux USB and chrooting into my NixOS installation, the kernel appears to be building without issues.
