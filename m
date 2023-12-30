From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In some cases, enabling networkd will break in-initrd network
Date: Sat, 30 Dec 2023 11:23:50 +0000
Message-ID: <157034.c1872508702@nixpkgs.nixlore.dev>
In-Reply-To: <157034@nixpkgs.nixlore.dev>
References: <157034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157034#issuecomment-1872508702
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this, just to be clear, if I enable `boot.initrd.systemd.enable = true` then networking in initrd with networkd enabled should work, right?

just so others coming across this know what to do.
