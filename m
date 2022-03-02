From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer is not recognized when SANE is enabled
Date: Wed, 02 Mar 2022 15:57:56 +0000
Message-ID: <147217.c1057088899@nixpkgs.nixlore.dev>
In-Reply-To: <147217@nixpkgs.nixlore.dev>
References: <147217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147217#issuecomment-1057088899
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok so when the device is owned by lp, it also works with the scanner. Reading you it looks like an issue with upstream udev rules, I wonder if filing a bug upstream is warranted.

Seems to be a known issue:
https://gitlab.com/sane-project/backends/-/issues/546
https://github.com/OpenPrinting/cups/issues/314
