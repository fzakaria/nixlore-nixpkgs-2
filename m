From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Decent Sampler
Date: Thu, 07 Dec 2023 10:41:05 +0000
Message-ID: <238499.c1845105107@nixpkgs.nixlore.dev>
In-Reply-To: <238499@nixpkgs.nixlore.dev>
References: <238499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238499#issuecomment-1845105107
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some more digging and it appears that only `pkgs.xorg.libX11` is needed.
If I remove that then we go back to segfaulting.
