From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: rename passwordFile in hashedPasswordFile
Date: Mon, 11 Sep 2023 17:29:54 +0000
Message-ID: <254080.r1620494137@nixpkgs.nixlore.dev>
In-Reply-To: <254080@nixpkgs.nixlore.dev>
References: <254080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254080#pullrequestreview-1620494137
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good, but since this requires a bit more machinery than a "simple" rename maybe we should attach a timeout to it? something like `This legacy option will be removed in 24.11.` or something like that.

(we're carrying a bunch of renames we probably should've dropped ages ago, getting into the habit of making clear *when* that'll happen sounds like a good idea)

Reviewed-by: pennae <pennae@users.noreply.github.com>
