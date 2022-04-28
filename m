From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: add wait_before_entry
Date: Thu, 28 Apr 2022 15:19:57 +0000
Message-ID: <170636.c1112339064@nixpkgs.nixlore.dev>
In-Reply-To: <170636@nixpkgs.nixlore.dev>
References: <170636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170636#issuecomment-1112339064
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... i am stumbling on this a bit:


- from just looking at the interface without the implementation, it's not really obvious (which could be fixed with enhanced documentation)
 - it's much more code and added complexity on the driver side (so more work for us to maintain) than it relieves on the user side
 - the wait and timeout semantics are harder to tune for the user than when the user uses `wait_until succeeds/fails` to explicitly wait until the wanted conditions are met.
