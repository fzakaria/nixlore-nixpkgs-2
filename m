From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-22.11] kernel updates
Date: Thu, 12 Jan 2023 15:45:28 +0000
Message-ID: <210347.c1380588783@nixpkgs.nixlore.dev>
In-Reply-To: <210347@nixpkgs.nixlore.dev>
References: <210347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210347#issuecomment-1380588783
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hehe
```
nix-repl> linux_testing_hardened
error: linux_testing_hardened has been removed, please use linux_latest_hardened

nix-repl> linux_latest_hardened
error: The attribute `linuxPackages_hardened_latest' was dropped because [...]
```
Well, if hardened 6.0 exists there, perhaps it's not so important to test it?
