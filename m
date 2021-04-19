From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] displaylink: 5.3.1 -> 5.4.0 (+evdi)
Date: Mon, 19 Apr 2021 06:31:04 +0000
Message-ID: <119664.c822207533@nixpkgs.nixlore.dev>
In-Reply-To: <119664@nixpkgs.nixlore.dev>
References: <119664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119664#issuecomment-822207533
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like evdi has dropped support for `4.14` and `4.9`, please update the `broken` attribute
> 
> ```
>   broken = versionOlder kernel.version "4.19" || stdenv.isAarch64;
> ```
> 
> ```
> 3 packages failed to build:
> displaylink linuxPackages_4_14.evdi linuxPackages_4_9.evdi
> ```

Fixed in newest commit :)

EDIT: did my squash wrong, just going to fix this.
EDIT2: Fixed :)
