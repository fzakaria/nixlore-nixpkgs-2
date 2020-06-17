From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonRecompileBytecodeHook regressions
Date: Wed, 17 Jun 2020 12:56:25 +0000
Message-ID: <90516.c645356526@nixpkgs.nixlore.dev>
In-Reply-To: <90516@nixpkgs.nixlore.dev>
References: <90516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90516#issuecomment-645356526
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Effectively reverted this hook in b7aec77a7ba690dc9643a9989ad4e38b65fee4c6 because of too many regressions. The code is still there, its just turned off.
