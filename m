From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B+ does not boot with latest kernel from 21.11
Date: Thu, 06 Jun 2024 12:10:08 +0000
Message-ID: <162435.c2152251428@nixpkgs.nixlore.dev>
In-Reply-To: <162435@nixpkgs.nixlore.dev>
References: <162435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162435#issuecomment-2152251428
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same issue on a pi 4 when upgrading to 24.05. Mine however still tried to boot 23.11. So it was even trickier for me to diagnose.

It would be really good to have this automated if possible, otherwise clearly documented and give some kind of notification to the end user somehow.

I wonder if it is possible to get around this issue by flashing a uefi firmware instead of using uboot directly 🤔 [https://github.com/pftf/RPi4](https://github.com/pftf/RPi4)
