From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Thu, 13 May 2021 17:00:44 +0000
Message-ID: <121777.c840695430@nixpkgs.nixlore.dev>
In-Reply-To: <121777@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#issuecomment-840695430
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I test the pastthru test?

`nix-build -A dendrite.passthru.tests`



> Will the passthru need to be special cased for darwin, as I'm not sure the test will work.

No need to, ofborg only runs tests on Linux.



> Re: hardening the module and adding a test, I'll do that in a separate PR.

I'm strongly opposed to that. We either fix the module now or remove it from 21.05.
