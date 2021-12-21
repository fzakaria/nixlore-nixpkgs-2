From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: create destination directory
Date: Tue, 21 Dec 2021 18:36:41 +0000
Message-ID: <151573.r837751554@nixpkgs.nixlore.dev>
In-Reply-To: <151573@nixpkgs.nixlore.dev>
References: <151573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151573#pullrequestreview-837751554
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change makes `makeBinaryWrapper`'s behavior identical to that of `makeWrapper`:

https://github.com/NixOS/nixpkgs/blob/436698cab9de492fb44205dacb8ca4a459e811a5/pkgs/build-support/setup-hooks/make-wrapper.sh#L31-L38

Hence I approve.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
