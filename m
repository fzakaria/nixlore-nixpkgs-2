From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [21.11] php.packages.composer: 2.1.9 -> 2.3.5
Date: Fri, 15 Apr 2022 15:56:22 +0000
Message-ID: <168785.r943519357@nixpkgs.nixlore.dev>
In-Reply-To: <168785@nixpkgs.nixlore.dev>
References: <168785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168785#pullrequestreview-943519357
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On a side-note I don't see why we shouldn't backport composer by default in the future, this would've aved the additional workload of cherry-picking each update now.

Considering that composer seems to rather strictly adhere to semver I wouldn't worry here as long as we don't have to backport major updates or updates that drop support for PHP versions we still support (which seems rather unlikely since they supported 5.3 for quite a while now and now support everything back to 7.2).

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
