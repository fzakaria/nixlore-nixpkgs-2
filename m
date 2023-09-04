From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotdoc: 0.13.7 -> 0.15
Date: Mon, 04 Sep 2023 23:52:52 +0000
Message-ID: <252196.c1705774529@nixpkgs.nixlore.dev>
In-Reply-To: <252196@nixpkgs.nixlore.dev>
References: <252196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252196#issuecomment-1705774529
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Triggering the gstreamer tests again since gst_all_1.gstreamer on x86_64-darwin failed with what looks like unrelated errors:

Staging PRs often time out on Darwin due to LLVM rebuilds, and that seems to be what at least happened this most recent run

I'm running my own builds of the entire gstreamer suite right now on a few platforms with this cherry-picked onto nixos-unstable, and I will be merging when they all finish
