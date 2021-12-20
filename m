From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix: 2.4 -> 2.5.1
Date: Mon, 20 Dec 2021 16:37:30 +0000
Message-ID: <151419.c998089581@nixpkgs.nixlore.dev>
In-Reply-To: <151419@nixpkgs.nixlore.dev>
References: <151419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151419#issuecomment-998089581
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Seems like this causes nix-2.3.16 to rebuild. It's not a huge deal but what is that due to and can it be avoided?
> 
> [9848c37](https://github.com/NixOS/nixpkgs/commit/9848c378ed3df76a2ccb4c8be9f131c1635371e6) causes this one final time.
> 
> We should only add `derivation` arguments that are used by the build. Otherwise, the hash becomes sensitive to things it shouldn't.

Thank you, I am satisfied with this answer
