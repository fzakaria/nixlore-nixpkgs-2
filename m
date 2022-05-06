From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnum4: Does not build with mingwW64
Date: Fri, 06 May 2022 15:30:42 +0000
Message-ID: <171815.c1119743285@nixpkgs.nixlore.dev>
In-Reply-To: <171815@nixpkgs.nixlore.dev>
References: <171815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171815#issuecomment-1119743285
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can probably disable stack protector only for this particular architecture, since stack protection is considered worth the price for most use-cases.

Welp, here you go: https://github.com/NixOS/nixpkgs/pull/171828
