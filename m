From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: remove supported, replace with flakeExposed
Date: Mon, 11 Apr 2022 20:32:24 +0000
Message-ID: <168316.c1095538033@nixpkgs.nixlore.dev>
In-Reply-To: <168316@nixpkgs.nixlore.dev>
References: <168316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168316#issuecomment-1095538033
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think just renaming the `hydra` attribute to `nativeStdenvAvailable` makes more sense (as it's the only thing it's actually used for). What do you think?

cc @zimbatm
