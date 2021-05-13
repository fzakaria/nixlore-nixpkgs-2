From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Thu, 13 May 2021 16:24:22 +0000
Message-ID: <121777.c840673704@nixpkgs.nixlore.dev>
In-Reply-To: <121777@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#issuecomment-840673704
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and updated the test. Questions:

1. How do I test the pastthru test? I've validated the test works with `NIX_PATH=nixpkgs=$(pwd) nix-build '<nixpkgs/nixos/tests/dendrite.nix>'`
2. Will the passthru need to be special cased for darwin, as I'm not sure the test will work.

Re: hardening the module and adding a test, I'll do that in a separate PR.
