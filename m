From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: merge `/bin` into `/usr`
Date: Wed, 03 Aug 2022 20:49:15 +0000
Message-ID: <185040.c1204468284@nixpkgs.nixlore.dev>
In-Reply-To: <185040@nixpkgs.nixlore.dev>
References: <185040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185040#issuecomment-1204468284
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @NickCao in https://github.com/NixOS/nixpkgs/issues/184826#issuecomment-1204282156.  We should be trying to reduce how many impure paths we have on NixOS, definitely not adding more impure paths, which this change would do.
