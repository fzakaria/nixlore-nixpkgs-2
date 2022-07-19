From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.24.06 -> 6.26.04
Date: Tue, 19 Jul 2022 16:13:58 +0000
Message-ID: <182037.c1189275968@nixpkgs.nixlore.dev>
In-Reply-To: <182037@nixpkgs.nixlore.dev>
References: <182037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182037#issuecomment-1189275968
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we need to patch `llvm9` (which means re-compile it I guess) because this `PIE` flag is backported by ROOT developer?

Is this flag information only (mostly)? I'm just wondering if we want to jump to ROOT 6.26 (in the research group I belong to) in the future, we can just use the official `llvm9` w/o this patch to speed up compilation :-)
