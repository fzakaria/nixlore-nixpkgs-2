From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Fri, 04 Aug 2023 20:39:29 +0000
Message-ID: <238323.c1666158380@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#issuecomment-1666158380
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly tried to test https://github.com/NixOS/nixpkgs/issues/148189 but ran into an unrelated issue (ccache tests failing), and I don't have the energy right now to try to set it up properly. Unfortunately, testing this right now for anyone else will require building a ton of things on `staging` (it took me about 3-4 hours), so perhaps we can wait until this gets built in staging-next before asking for help testing it.

It doesn't look entirely related to https://github.com/NixOS/nixpkgs/issues/154203 but I am also not sure.
