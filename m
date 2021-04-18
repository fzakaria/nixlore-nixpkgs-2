From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 09:42:41 +0000
Message-ID: <119731.c821963103@nixpkgs.nixlore.dev>
In-Reply-To: <119731@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#issuecomment-821963103
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [NixOS/ofborg#524](https://github.com/NixOS/ofborg/issues/524)
> 
> `ofborg` eval doesn't check `passthru`, we probably want to resolve that first before we recommend it in the manual.

we should definitely double-check that - my impression is that ofborg will run the tests for derivations that it builds. That issue seems to say ofbord usually checks derivations it doesn't build at least evaluate correctly, but that that doesn't work for passthru derivations. Not *sure* though.
