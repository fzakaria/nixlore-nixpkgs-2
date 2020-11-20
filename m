From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.wayland does not compile
Date: Fri, 20 Nov 2020 13:53:06 +0000
Message-ID: <103193.c731182756@nixpkgs.nixlore.dev>
In-Reply-To: <103193@nixpkgs.nixlore.dev>
References: <103193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103193#issuecomment-731182756
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thoughts after a quick chat on #wayland, does it even make sense to be linking against libwayland statically considering it's linked dynamically by mesa?

You might want to build mesa statically (if that's possible)?
