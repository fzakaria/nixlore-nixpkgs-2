From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ZFS in combination with suspend to disk may cause filesystem corruption
Date: Thu, 15 Jul 2021 18:23:32 +0000
Message-ID: <106093.c880917129@nixpkgs.nixlore.dev>
In-Reply-To: <106093@nixpkgs.nixlore.dev>
References: <106093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106093#issuecomment-880917129
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to automatically add `boot.kernelParams = [ "nohibernate" ];` in cases where zfs is in use?

This. A note in wiki or manual will be good too.

EDIT: Done (https://nixos.wiki/wiki/NixOS_on_ZFS).
