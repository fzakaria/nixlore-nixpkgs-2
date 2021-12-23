From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5{12,14,15}: use default stdenv on darwin
Date: Thu, 23 Dec 2021 21:42:44 +0000
Message-ID: <151903.c1000535406@nixpkgs.nixlore.dev>
In-Reply-To: <151903@nixpkgs.nixlore.dev>
References: <151903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151903#issuecomment-1000535406
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build `qt512.full` and `qt515.full` (modulo `qt515.webengine` which is broken) without any issues.

I also built `gmic-qt` against `libsForQt512`, `libsForQt514` and `libsForQt515` and it worked nicely.
