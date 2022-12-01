From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 23:21:32 +0000
Message-ID: <201859.c1334572777@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1334572777
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened #204023 to ensure resholve and dependents can build.

@fabianhjr This should cross resholve and the following direct dependents off your list:

- arch-install-scripts
- bashup-events
- bats
- dgoss
- git-ftp
- ix
- mons
- msmtp
- resholve
- shunit2 
- pdf2odt
- yadm

I think it also crosses the following packages that use bats off?
- bash-preexec
- packcc
