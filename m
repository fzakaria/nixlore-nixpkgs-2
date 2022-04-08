From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: add separate .dev output
Date: Fri, 08 Apr 2022 01:37:40 +0000
Message-ID: <167728.c1092356551@nixpkgs.nixlore.dev>
In-Reply-To: <167728@nixpkgs.nixlore.dev>
References: <167728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167728#issuecomment-1092356551
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we simply add this to the `libsForQt5.mkDerivation` builder instead? There might be others that we then get fixed "for free" and all Qt applications *should* be propagating some builds and therefore not have an empty $dev.
