From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kvmfr + zen kernel
Date: Sun, 20 Aug 2023 15:05:11 +0000
Message-ID: <250368.c1685307063@nixpkgs.nixlore.dev>
In-Reply-To: <250368@nixpkgs.nixlore.dev>
References: <250368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250368#issuecomment-1685307063
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably need to include https://github.com/gnif/LookingGlass/commit/e32b292cc1ba089db6ed28e4d5eb0fc8cc4c2235 as patch since linux_zen is already on 6.4. 

I'll test that later
