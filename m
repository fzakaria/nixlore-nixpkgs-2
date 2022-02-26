From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 3.4.4 -> 4.0.1
Date: Sat, 26 Feb 2022 01:18:49 +0000
Message-ID: <160410.c1051415528@nixpkgs.nixlore.dev>
In-Reply-To: <160410@nixpkgs.nixlore.dev>
References: <160410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160410#issuecomment-1051415528
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @nixos/podman

Are we okay with removing the `dnsname` module if we can replace it with an equivalent that uses `netavark`?

Having different `podman` modules that switch between backends is probably more complicated than we really want to have to deal with.
