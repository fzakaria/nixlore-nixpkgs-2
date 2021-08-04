From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nodejs fix darwin build
Date: Wed, 04 Aug 2021 02:53:59 +0000
Message-ID: <132543.c892319808@nixpkgs.nixlore.dev>
In-Reply-To: <132543@nixpkgs.nixlore.dev>
References: <132543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132543#issuecomment-892319808
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok here is what I found out about this.
From this issue https://github.com/dart-lang/sdk/issues/42034
it makes me think that the original signpost problem is just an old macosx sdk.

From this issuehttps://github.com/NixOS/nixpkgs/issues/63046
it makes me think that including libsystem has come conflicting headers with the apple_sdk it seems.
If there is anybody who knows darwin a bit better I would be interested to get some feedback.
I don't know what to try next.
I will leave this open for one more week just in case someone sees is.
