From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: add more options to NixOS module and expose unwrapped package
Date: Fri, 17 Mar 2023 23:55:01 +0000
Message-ID: <220450.c1474526256@nixpkgs.nixlore.dev>
In-Reply-To: <220450@nixpkgs.nixlore.dev>
References: <220450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220450#issuecomment-1474526256
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out the staging-next merge broke qtile, so could you add a quick extra commit here to change `wlroots` in the qtile derivation to `wlroots_0_16` to match https://github.com/NixOS/nixpkgs/commit/b60a1fef4af412cb7c456a3199bcdc25f6783c3b?

That seems to fix it
