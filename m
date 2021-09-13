From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix ini generators
Date: Mon, 13 Sep 2021 15:43:47 +0000
Message-ID: <137471.c918324081@nixpkgs.nixlore.dev>
In-Reply-To: <137471@nixpkgs.nixlore.dev>
References: <137471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137471#issuecomment-918324081
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that avoiding collisions is good in general but in this case it only collides if there is an attribute named `type` with the value of `"derivation"`, and I can't imagine this ever happening for an attribute set that _isn't_ actually a derivation. So it should be relatively safe for the time being.
