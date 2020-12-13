From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopenssl: 19.1.0 -> 20.0.0
Date: Sun, 13 Dec 2020 09:18:43 +0000
Message-ID: <105454.c743977788@nixpkgs.nixlore.dev>
In-Reply-To: <105454@nixpkgs.nixlore.dev>
References: <105454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105454#issuecomment-743977788
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch. Looking into this a bit, though it's not my comfort zone.

First observations: 2047, 12, 20, 17, 11, 20 is indeed 2460474680 since epoch, which is indeed larger than fits in a signed 32-bit int (2^31=2147483648)
