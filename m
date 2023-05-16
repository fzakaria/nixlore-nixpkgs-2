From: "YBeaugnon" <YBeaugnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: hooks support
Date: Tue, 16 May 2023 15:45:47 +0000
Message-ID: <232250.c1549925408@nixpkgs.nixlore.dev>
In-Reply-To: <232250@nixpkgs.nixlore.dev>
References: <232250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232250#issuecomment-1549925408
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it'd be better from a UX standpoint. But i don't see a way to allow mixing nixos managed and manually added hooks if we place them under ```/var/lib/libvirt/hooks/<driver>.d```, that said, i realize that it might not make much sense to mix those.
Forcing hooks to be managed by the module would also fix confusions and forbid hacks described in https://github.com/NixOS/nixpkgs/issues/51152.
