From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Mon, 20 Feb 2023 07:42:17 +0000
Message-ID: <216991.c1436488109@nixpkgs.nixlore.dev>
In-Reply-To: <216991@nixpkgs.nixlore.dev>
References: <216991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216991#issuecomment-1436488109
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi i removed your gcc13 fix as they don't support gcc13 (https://github.com/NixOS/nixpkgs/commit/0e1c9977e9325f4dec21c46a80badf3b525aed48). when they do, it should not be needed

That is a bit unusual reason to remove a patch that fixes a) guaranteed build failure on a compiler that will soon release b) accepted upstream. Does patch fail to apply or cause other issues?
