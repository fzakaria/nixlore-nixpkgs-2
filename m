From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu 6.2.0->7.0.0 causes colima to hard-crash M1 Macbook Pro
Date: Mon, 02 May 2022 18:40:54 +0000
Message-ID: <171283.c1115234479@nixpkgs.nixlore.dev>
In-Reply-To: <171283@nixpkgs.nixlore.dev>
References: <171283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171283#issuecomment-1115234479
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't have expected unstable to be on a lower version the master

We do have a proper doc with diagrams as to how the various branches and channels work somewhere in the repo but I couldn't find it ...

TLDR: changes go to master first and then they get pushed to each channel automatically.

`0.10.0` is already in `nixpkgs-unstable` and `nixos-unstable-small`, it'll be in `nixos-unstable` soon.

https://nixpk.gs/pr-tracker.html?pr=170608
