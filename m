From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.attrs: 22.2.0 -> 23.1.0
Date: Sat, 12 Aug 2023 18:06:38 +0000
Message-ID: <246582.r1575316367@nixpkgs.nixlore.dev>
In-Reply-To: <246582@nixpkgs.nixlore.dev>
References: <246582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246582#pullrequestreview-1575316367
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. `attrs` is too hard to test locally IMO, as it requires building a big chunk of the stdenv. We might find that some dependents have version constraints that need relaxing on staging, so let's keep an eye out for that.

Reviewed-by: tjni <tjni@users.noreply.github.com>
