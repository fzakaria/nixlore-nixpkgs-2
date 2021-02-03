From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: 6.0.1 -> 6.1.0
Date: Wed, 03 Feb 2021 14:10:41 +0000
Message-ID: <111622.c772538554@nixpkgs.nixlore.dev>
In-Reply-To: <111622@nixpkgs.nixlore.dev>
References: <111622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111622#issuecomment-772538554
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably either keep the `throw` around or adjust the `meta.platforms` attribute, so this throws an error, if anyone tries to build it on anything but x86_64 linux.
