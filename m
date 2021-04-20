From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: update to 1.20.0, replace zlib to zlib-ng
Date: Tue, 20 Apr 2021 22:31:44 +0000
Message-ID: <118338.r640475252@nixpkgs.nixlore.dev>
In-Reply-To: <118338@nixpkgs.nixlore.dev>
References: <118338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118338#pullrequestreview-640475252
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If we're going to merge the stable update before branch-off, it might be worth mentioning in the release notes. Might also not be, idk.

All the tests still seem to pass. I haven't rolled this release (1.20.0) out in our infrastructure yet, but it seems equivalent to 1.19.10 when looking through the commit history here https://hg.nginx.org/nginx, which we have been running, including the zlib change. Although we don't use zlib with nginx in many places.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
