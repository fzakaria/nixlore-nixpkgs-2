From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: big closure size of gdb due to multitarget
Date: Wed, 26 Jul 2023 08:34:41 +0000
Message-ID: <203962.c1651230061@nixpkgs.nixlore.dev>
In-Reply-To: <203962@nixpkgs.nixlore.dev>
References: <203962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203962#issuecomment-1651230061
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approach could be to keep `gdb` support all targets (so remote debugging on non-native targets still work) but disable the simulators (`--disable-sim`).  or package them separately.  This would significantly reduce the size.

I am honestly not sure if those are used much.
