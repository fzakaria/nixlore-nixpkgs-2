From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Better type deprecation messages
Date: Fri, 04 Sep 2020 13:36:14 +0000
Message-ID: <97114.c687149983@nixpkgs.nixlore.dev>
In-Reply-To: <97114@nixpkgs.nixlore.dev>
References: <97114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97114#issuecomment-687149983
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about the message: `loaOf` and `list` have been completely removed can still be used `string` can still be used.

Not sure what you mean. `loaOf` is still there, it's just deprecated and aliased to `attrsOf`. `string` is also still there, it's also just deprecated and aliased to `separatedString " "`. Once they have been deprecated long enough we can remove them.
