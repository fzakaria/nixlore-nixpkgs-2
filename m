From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Mon, 03 Oct 2022 16:00:27 +0000
Message-ID: <194232.r1128650251@nixpkgs.nixlore.dev>
In-Reply-To: <194232@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#pullrequestreview-1128650251
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Changelog sounds fine (signatures refer to cryptographic, not function ones): https://lists.freedesktop.org/archives/poppler/2022-August/015313.html
https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-22.08.0...poppler-22.09.0

But it still appears to break Inkscape and `scribusUnstable`. Please make sure they build by applying patches from upstream or other distributions.
