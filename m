From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-09-17
Date: Wed, 22 Sep 2021 08:24:15 +0000
Message-ID: <138268.c924700001@nixpkgs.nixlore.dev>
In-Reply-To: <138268@nixpkgs.nixlore.dev>
References: <138268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138268#issuecomment-924700001
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 There seem to be some breakage on xinstall-netbsd on darwin
https://hydra.nixos.org/build/153781256/nixlog/2
it looks like it happened after one of the commits https://hydra.nixos.org/api/scmdiff?uri=https%3A%2F%2Fgithub.com%2Fnixos%2Fnixpkgs.git&rev1=e613f352108e68b490af0026891beff06b184a2d&branch=&type=git&rev2=92a6b7171f6edff48df0e0fc51711071e9ad1a86
I've checked through your commits and they appear unrelated though. You might know better how to make the fix. It appears to be a missing /lib path.
I'm happy to test on darwin if you need.
