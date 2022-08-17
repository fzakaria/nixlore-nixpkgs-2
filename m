From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 17 Aug 2022 22:35:50 +0000
Message-ID: <162484.c1218560585@nixpkgs.nixlore.dev>
In-Reply-To: <162484@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#issuecomment-1218560585
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please tell me more slightly_smiling_face
> I'm mainting keter for supercede but if I could replace it with
> a stock solution all the better.

Set up your NixOS config so each instance can take in it's own app derivation, then you can do an A/B style thing, separating your deploys into two:
- Switch A to new version
- Wait for it to start up, see that works
- Switch B to new version

<hr>

Anyway, back on the whole review grind thing, I'll reply to everything again soon. Hopefully not going to give up on this before you since you seem to have pretty incredible amounts of patience even as I pick apart every other line and point at the smallest things.
