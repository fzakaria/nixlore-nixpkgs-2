From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: 1.6.0 -> 1.6.6
Date: Sat, 25 Jul 2020 09:52:09 +0000
Message-ID: <93752.r455275167@nixpkgs.nixlore.dev>
In-Reply-To: <93752@nixpkgs.nixlore.dev>
References: <93752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93752#pullrequestreview-455275167
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to upstream, these patch releases should not be used:

https://github.com/tdlib/td/issues/913#issuecomment-583078147

We should add a comment to the `src` attribute to warn people in the future to not upgrade to anything else than x.y.0 with a link to that issue.
