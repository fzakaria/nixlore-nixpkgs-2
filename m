From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vte: fix cross
Date: Sun, 11 Sep 2022 07:45:48 +0000
Message-ID: <183278.c1242909310@nixpkgs.nixlore.dev>
In-Reply-To: <183278@nixpkgs.nixlore.dev>
References: <183278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183278#issuecomment-1242909310
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a good change, as explained above.  Really it should just be marked broken on old GCC.  There's nothing we can do apart from manually override GCC to a newer version for all dependents, or update GCC on aarch64.
