From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 19:14:46 +0000
Message-ID: <199599.c1317541258@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317541258
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The only issue is that this is backwards-incompatible since it was not needed before. But maybe we can make it so it always is readable.
> 
> Well, the wrappers are buit from a public source so not supposed to be secret, and «make them readable» happens at the same time as new wrapper gets used, so each generation will always have these things in a compatible way?

Yeah I was not worried about leaking secrets here, but more about people using different options for the `permissions` option of the wrapper, but I got this fixed now as well.
