From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modDirVersion 5.4.89-hardened specified in the Nix expression is wrong, it should be: 5.4.89.a-hardened
Date: Fri, 22 Jan 2021 14:46:21 +0000
Message-ID: <110302.c765452323@nixpkgs.nixlore.dev>
In-Reply-To: <110302@nixpkgs.nixlore.dev>
References: <110302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110302#issuecomment-765452323
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is essentially #108707 and should be fixed by 929f40967093bdcdd7ada92c1025879df8e1ea61 for 20.09.
Hardened kernel 5.4.91.a should be coming through to the channel, `nixos-20.09.2660.da3378c4aaf` or later is available on the `nixos-20.09` channel.

Can you try `nixos-rebuild switch --upgrade` and let us know if that works for you?
