From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-wmbus: init at unstable-2022-05-07
Date: Sat, 18 Mar 2023 14:51:17 +0000
Message-ID: <221814.c1474870736@nixpkgs.nixlore.dev>
In-Reply-To: <221814@nixpkgs.nixlore.dev>
References: <221814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221814#issuecomment-1474870736
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comments. I don't prepare that many packages, never came across `makeFlags` yet.

I have applied all your comments. I have changed the `makeFlags` values though a bit, leaving most of them empty. This way the version number gets formatted nicely as `rtl_wmbus: 388e7adb8e87caba2fcd50de979a6473e66d475b`. With the `unknown` values in place it was something significantly uglier, a concatenation of `unknown` (twice) and also something else.
