From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD random video crash
Date: Mon, 14 Jun 2021 16:25:16 +0000
Message-ID: <126771.c860818354@nixpkgs.nixlore.dev>
In-Reply-To: <126771@nixpkgs.nixlore.dev>
References: <126771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126771#issuecomment-860818354
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverting https://github.com/NixOS/nixpkgs/commit/9380cb337c73af4c630e7d6896eec0168aee281f helped and there are no more crashes for me after a whole day of work.

x395 with Sway on 21.05 with linux_zen kernel
```
uname -a
Linux cobalt 5.12.9-zen1 #1-NixOS ZEN SMP Tue Jan 1 00:00:00 UTC 1980 x86_64 GNU/Linux
```

Feel free to use my branch based on top of nixos-unstable while waiting for fix upstream (there are some other changes, most notably latest nvim, but for the rest it's the same):
https://github.com/rvolosatovs/nixpkgs/commit/1bde75899a6946da9c43e78173537c48e8919074
