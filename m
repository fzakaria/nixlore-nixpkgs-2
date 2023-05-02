From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvme: fix manpage reproducibility
Date: Tue, 02 May 2023 13:35:15 +0000
Message-ID: <229473.r1409118700@nixpkgs.nixlore.dev>
In-Reply-To: <229473@nixpkgs.nixlore.dev>
References: <229473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229473#pullrequestreview-1409118700
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified it indeed sets the date of the manpage to the timestamp of the checked-out source.

(unfortunate that `fetchFromGitHub` sets that to January 1980 instead of something sensible like the date of the latest commit, but that's outside the scope of this change)

Reviewed-by: raboof <raboof@users.noreply.github.com>
