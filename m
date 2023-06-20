From: "superwhiskers" <superwhiskers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rakudo: 2023.04 -> 2023.05
Date: Tue, 20 Jun 2023 20:53:38 +0000
Message-ID: <235527.c1599479239@nixpkgs.nixlore.dev>
In-Reply-To: <235527@nixpkgs.nixlore.dev>
References: <235527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235527#issuecomment-1599479239
X-GitHub-Login: superwhiskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

however, if you want to break them out, it'd be best to update them in a specific order because of the dependency chain (rakudo depends on nqp which depends on moarvm). ultimately, it's best to just update them all in lockstep
