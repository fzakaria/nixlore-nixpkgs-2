From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: 21.4.0 -> 21.5.0
Date: Sat, 24 Jun 2023 13:22:31 +0000
Message-ID: <239585.c1605490567@nixpkgs.nixlore.dev>
In-Reply-To: <239585@nixpkgs.nixlore.dev>
References: <239585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239585#issuecomment-1605490567
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to mention that the security patch from #238061 is still unknown and that this release also includes some kind of new security hardening

> *Implements a number of security hardening measures designed to reduce the chances of a exploit chain.*  
> \- [release note of drawio-desktop 21.5.0](https://github.com/jgraph/drawio-desktop/releases/tag/v21.5.0)

Should we just backport the whole app, since there has been no major release since the new NixOS version, or should we still wait for the previous security patch to be released ?
