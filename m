From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Debian package states that sandbox must equal false for it to work on Debian but issue does not exist
Date: Tue, 14 May 2024 04:24:03 +0000
Message-ID: <250382.c2109255497@nixpkgs.nixlore.dev>
In-Reply-To: <250382@nixpkgs.nixlore.dev>
References: <250382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250382#issuecomment-2109255497
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how it is related to this : ` dhcp: fix build with sandbox=false #47794 ` dhcp still does not build with `sandbox=true` under Debian with Nix ?

There was someone that talked about a source of impurity maybe at hand here making the need to disable the sandbox so this issue should be documented and may need to be fixed at some point, no ? Or I'm misunderstanding something here ?
