From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.wayland does not compile
Date: Fri, 13 Nov 2020 01:33:45 +0000
Message-ID: <103193.c726449969@nixpkgs.nixlore.dev>
In-Reply-To: <103193@nixpkgs.nixlore.dev>
References: <103193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103193#issuecomment-726449969
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thoughts after a quick chat on #wayland, does it even make sense to be linking against libwayland statically considering it's linked dynamically by mesa?
