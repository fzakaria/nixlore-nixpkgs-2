From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Wed, 24 Feb 2021 08:51:33 +0000
Message-ID: <112477.c784914477@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-784914477
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added two TODOs
- improve overriding various steps of the derivation. (at the moment I personally don't use it, but I'm sure somebody will need this soon)
- Figure out a way to do Fixed output derivation with a hash with a way that plays well with Phoenix projects that have frontend dependencies.

I've removed the passthru stuff since we don't use it anymore

I've added a wrapper inside the build to set a default for RELEASE_TMP

I've added an example service in the docs for people who are interested. I've taken it from [here](https://github.com/cw789/elixir_nix_example/blob/main/pkg/service.nix) thanks @cw789 , I've incorporated @minijackson 's suggestions, thanks too!

I believe this PR is ready for prime time.

Please let me know if you have any more comments in the next few days before I ask someone with merge rights to have a look at it.
