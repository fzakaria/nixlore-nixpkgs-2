From: "korfuri" <korfuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling nixos for armv6l failing to build File-ShareDir
Date: Fri, 22 Jul 2022 20:17:56 +0000
Message-ID: <112173.c1192905533@nixpkgs.nixlore.dev>
In-Reply-To: <112173@nixpkgs.nixlore.dev>
References: <112173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112173#issuecomment-1192905533
X-GitHub-Login: korfuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that 3edf750956f235aee8c4a1f06fbb80bb096d92c9 reintroduced the breakage. That commit was immediately followed by 6308561c52d606e6a8a78f5c1106b679767a899b which is a security update, so I'm assuming it's not a good idea to revert. I'm poking at this now but I'm very unfamiliar with Perl, so I opened #182502 to follow up.
