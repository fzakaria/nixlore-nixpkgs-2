From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-ffmpeg: 5.0.1-5 -> 5.0.1-6, bump nv-codec-headers to v11
Date: Sun, 26 Jun 2022 19:53:10 +0000
Message-ID: <178276.c1166628782@nixpkgs.nixlore.dev>
In-Reply-To: <178276@nixpkgs.nixlore.dev>
References: <178276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178276#issuecomment-1166628782
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any reason to not bump nv-codec-headers globally ?

I am simply not familiar enough with nv-codec-headers, and assumed that if there are separate packages (with the "old" 9 version being the default) there must be a reason for it. So for now, I did the conservative thing - if jellyfin-ffmpeg maintainers say that they expect v11, that's good enough for this change.

Grepping through nixpkgs, it looks like Xpra uses 10, a couple packages use 11, and a few others use the unversioned attr. We could probably bump the default, but I'll defer this decision to the maintainers (and that should probably be its own PR). /cc @MP2E @zhaofengli .
