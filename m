From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Wed, 03 Feb 2021 17:40:04 +0000
Message-ID: <111687.c772691716@nixpkgs.nixlore.dev>
In-Reply-To: <111687@nixpkgs.nixlore.dev>
References: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687#issuecomment-772691716
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the cycle in 4.6.0 appears to involve a reference from the library files to the header files (in the binary of the library itself). This is a new cycle, not present in 4.5.0. Not shipping wolfssl-config does not help to fix this one, unfortunately.
