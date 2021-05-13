From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Thu, 13 May 2021 17:09:46 +0000
Message-ID: <121777.c840700903@nixpkgs.nixlore.dev>
In-Reply-To: <121777@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#issuecomment-840700903
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm strongly opposed to that. We either fix the module now or remove it from 21.05.

You are strongly demotivating me to contribute to nixpkgs. You should adjust how you talk to contributors, because I am losing interest in working with you.

1. I was planning on submitting the hardening PR this weekend. This PR is adding a test. The other PR will add hardening and an associated test. It's normal to scope PRs based on the features they add.
2. There are modules which leak secrets into the nix store. TLS certs/registration secrets are an *optional* component of the module.
