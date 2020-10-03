From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Sat, 03 Oct 2020 14:58:42 +0000
Message-ID: <99345.c703116578@nixpkgs.nixlore.dev>
In-Reply-To: <99345@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#issuecomment-703116578
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick question, now that we don't have ancient gstreamer in top-level could we move everything out of `gst_all_1`?

I'd be in favour of that, either making all packages top-level, or renaming `gst_all_1` to `gstreamer_all`, or maybe even better,  both (so that you can conveniently build build the entire `gstreamer` attrset with an easy-to-remember name).
