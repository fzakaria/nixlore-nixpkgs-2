From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnum4: Does not build with mingwW64
Date: Fri, 06 May 2022 14:32:26 +0000
Message-ID: <171815.c1119688933@nixpkgs.nixlore.dev>
In-Reply-To: <171815@nixpkgs.nixlore.dev>
References: <171815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171815#issuecomment-1119688933
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can probably disable stack protector only for this particular architecture, since stack protection is considered worth the price for most use-cases.

I have zero knowledge of mingw, but fwiw stack protection  exists there, although it is known to cause issues sometimes, e.g https://github.com/bitcoin/bitcoin/issues/107
