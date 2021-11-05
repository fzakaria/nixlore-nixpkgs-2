From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Fri, 05 Nov 2021 17:31:11 +0000
Message-ID: <142747.c962083435@nixpkgs.nixlore.dev>
In-Reply-To: <142747@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#issuecomment-962083435
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was bisecting `nixosTests.xfce` now and ended up here (1640359f33; retried a few times on the commit and its parent to confirm).  This currently blocks the nixos-unstable channel.
