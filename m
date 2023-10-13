From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix cross to/from musl
Date: Fri, 13 Oct 2023 10:48:56 +0000
Message-ID: <260641.c1761311058@nixpkgs.nixlore.dev>
In-Reply-To: <260641@nixpkgs.nixlore.dev>
References: <260641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260641#issuecomment-1761311058
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect issues on darwin, as this patches `configure.ac` and `autoreconfHook` is only included on non-Darwin.  (and it might be difficult to add because of stdenv bootstrapping)
