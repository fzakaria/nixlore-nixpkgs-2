From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: unstable-2022-06-04 -> unstable-2023-03-28
Date: Wed, 12 Apr 2023 09:08:03 +0000
Message-ID: <225481.r1380869537@nixpkgs.nixlore.dev>
In-Reply-To: <225481@nixpkgs.nixlore.dev>
References: <225481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225481#pullrequestreview-1380869537
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed Bibliogram support in <https://github.com/zedeus/nitter/pull/772>, we should remove `services.nitter.preferences.replaceInstagram` accordingly.

I'm not sure whether we should do that in this PR, though.
