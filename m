From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: add ASIX ax99100 out of tree kernel module
Date: Wed, 22 Jun 2022 11:27:14 +0000
Message-ID: <178547.c1162979777@nixpkgs.nixlore.dev>
In-Reply-To: <178547@nixpkgs.nixlore.dev>
References: <178547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178547#issuecomment-1162979777
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error seems to be `do not know how to unpack source archive /build/1229`

Intresting. if I build  it locally using `nix-build -A linuxPackages_5_10.ax99100 --pure` it works.

Is there a possibility to reproduce this issue local ?
