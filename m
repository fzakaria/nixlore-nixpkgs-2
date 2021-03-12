From: "d1egoaz" <d1egoaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.30.1 -> 2.30.2 (CVE-2021-21300)
Date: Fri, 12 Mar 2021 17:10:08 +0000
Message-ID: <115597.c797629353@nixpkgs.nixlore.dev>
In-Reply-To: <115597@nixpkgs.nixlore.dev>
References: <115597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115597#issuecomment-797629353
X-GitHub-Login: d1egoaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we backport this?

👋 I have actually a similar question. @SuperSandro2000 @primeos 


I wonder what is people workflow around what channels are you using to get latest security patched packages.

For example, git 2.30.2/2.29.3 were merged onto staging/staging-20.09 3 days ago.

I don't know how long it's going to take to get those patched packages into the channels available in https://search.nixos.org/packages 20.03, 20.09, and unstable.


I could have a derivation to get the latest available version for this package, but assuming I have 100s of packages, I won't be able to keep track what are the open security vulnerabilities that I'm not getting on my nix channels.


How do you guys keep your system secure with nix/nixpks?

Thanks
