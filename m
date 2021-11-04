From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] Misc static improvements (mainly ocaml and a regression linked to b0b5ef7286dca098f40f5075175105c3c0dfbe05)
Date: Thu, 04 Nov 2021 11:04:50 +0000
Message-ID: <133008.c960653482@nixpkgs.nixlore.dev>
In-Reply-To: <133008@nixpkgs.nixlore.dev>
References: <133008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133008#issuecomment-960653482
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kind of error is caused by a missing
```
hardeningDisable = [ "strictoverflow" ];
```
(see https://nixos.org/manual/nixpkgs/stable/#strictoverflow )
This PR does not change oveflow flags so probably it is not the cause.
I can make a PR to disable that, but I cannot test so I'd rather let someone else with access to a mac do it.
