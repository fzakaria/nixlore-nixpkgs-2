From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport staging-23.05] gst_all_1.*,python3Packages.gst-python: 1.22.4 -> 1.22.5
Date: Sun, 30 Jul 2023 00:05:13 +0000
Message-ID: <245932.c1656971174@nixpkgs.nixlore.dev>
In-Reply-To: <245932@nixpkgs.nixlore.dev>
References: <245932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245932#issuecomment-1656971174
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hold on, can we trim this down to just `gst-plugins-ugly`?

I think gstreamer does let you mix-and-match versions of the suite to some extent so it's possible that would technically work

But it should all be eligible for backport given it's a bug+security fix release and they release the entire suite at once (rather than individual components, other than gst-plugins-rs)

I suppose the alternative is doing one backport PR for gst-plugins-ugly (I forget the amount of rebuilds for the ugly plugin set alone, but it's possible that could go straight to `release-23.05`) and another for the rest of the suite
