From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwd needs restart after suspending
Date: Sat, 10 May 2025 15:13:56 +0000
Message-ID: <186274.c2868958547@nixpkgs.nixlore.dev>
In-Reply-To: <186274@nixpkgs.nixlore.dev>
References: <186274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186274#issuecomment-2868958547
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, so you might want to try without `networkmanager`, i.e. just `networking.wireless.iwd.enable = true;` and see if that works. Just to be sure it's about `iwd` and not a `networkmanager` bug (of which there are quite a few).
Otherwise there were a few issues with the `mt7921e` driver in the past, so you might want to have a look at the kernel logs (i.e. dmesg) as well if there is something related to `mt7921e` there.
