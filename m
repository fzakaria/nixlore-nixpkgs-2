From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: 1.8.0 -> 1.9.0
Date: Tue, 27 Dec 2022 10:05:13 +0000
Message-ID: <207879.r1230538476@nixpkgs.nixlore.dev>
In-Reply-To: <207879@nixpkgs.nixlore.dev>
References: <207879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207879#pullrequestreview-1230538476
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

These changes LGTM, thanks.

I would prefer if it was possible to disable the `InlineC` machinery, and also if there was a `configFile` option that allowed users to avoid learning the Nix->INI DSL (especially when migrating existing config). Neither of those are directly related to this PR though, so can be tackled later.

Reviewed-by: tazjin <tazjin@users.noreply.github.com>
