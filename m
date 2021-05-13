From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ell: 0.38 -> 0.40, iwd: 1.12 -> 1.14, ofono: 1.31 -> 1.32
Date: Thu, 13 May 2021 23:07:06 +0000
Message-ID: <122881.c840884984@nixpkgs.nixlore.dev>
In-Reply-To: <122881@nixpkgs.nixlore.dev>
References: <122881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122881#issuecomment-840884984
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like a bug in iwd to me – according to readme:

> When using --enable-external-ell build option, it is not required that the
> Embedded Linux library source code is available in the top level directory.

I would probably go with linking the header too until it is fixed upstream.
