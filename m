From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpm: pull patch pending upstream inclusion to fix parallel install
Date: Thu, 23 Jun 2022 20:35:57 +0000
Message-ID: <178380.c1164849774@nixpkgs.nixlore.dev>
In-Reply-To: <178380@nixpkgs.nixlore.dev>
References: <178380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178380#issuecomment-1164849774
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You wanna set enableParallelBuilding too or not?

Yeah, enabling it here sounds reasonable. Added `enableParallelBuilding = true;`. Thank you!
