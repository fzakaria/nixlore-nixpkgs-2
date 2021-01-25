From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 25 Jan 2021 19:40:01 +0000
Message-ID: <100655.c767065449@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-767065449
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I think the steam-runtime-tools changes might only be working because of "compensating errors", so I don't think I can merge them any time soon - I want to get this stuff working on NixOS, but not at the cost of regressing other OSs and environments.

I've left some suggestions on !228 for ways we can attack this from both the NixOS side and the pressure-vessel side, so that hopefully we can converge on something that works. The stack that @jbalme has been working on seems like it has a lot of potential - maybe that can be part of the answer?
