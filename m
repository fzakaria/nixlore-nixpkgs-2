From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 16 Dec 2020 03:05:06 +0000
Message-ID: <100655.c745732975@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-745732975
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smcv

So, I found out Nix ships it's own Scout runtime, and managed to fix a similar issue with that runtime. The runtime is used by setting the STEAM_RUNTIME environment variable.

Will there be a similar way to use a modified Soldier runtime, or will Steam only use Soldier as shipped through Steam?
