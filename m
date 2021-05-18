From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM output reorganization makes bfd unable to find LLVMGold.so
Date: Tue, 18 May 2021 17:30:18 +0000
Message-ID: <123361.c843383290@nixpkgs.nixlore.dev>
In-Reply-To: <123361@nixpkgs.nixlore.dev>
References: <123361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123361#issuecomment-843383290
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann Well I am thinking that might be tricky to upstream if there isn't any search path at all. But maybe there is and we just never took advantage of it?

Upstreamability is a valid concern, #123551 doesn't have that so we may want to fall back on the old solution. Not sure.
