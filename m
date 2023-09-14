From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Thu, 14 Sep 2023 10:32:10 +0000
Message-ID: <254915.c1719195460@nixpkgs.nixlore.dev>
In-Reply-To: <254915@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#issuecomment-1719195460
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we `rm -r` the vendored `libwebp` instead to have if fail early?

I'm not sure how we'd do that for a vendored libwebp copy in a dependent crate. If you have something more specific, I suppose we could add it though (although it shouldn't be using the vendored libwebp in our gst-plugins-rs anyway on major platforms or for cross to major platforms afaict)
