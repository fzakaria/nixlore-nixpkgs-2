From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add libxkbcommon+wayland for ozone/wayland
Date: Sat, 05 Sep 2020 19:51:30 +0000
Message-ID: <97201.c687654982@nixpkgs.nixlore.dev>
In-Reply-To: <97201@nixpkgs.nixlore.dev>
References: <97201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97201#issuecomment-687654982
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Yes, I figured there would be some issues with complications with chromium here. IMO we should make life easy for ourselves, remove `useOzone` and always build with `libxkbcommon/wayland` but maybe a more granular solution is warranted?

LMK what you think, I might spend some time this weekend trying builds of chromium on a big VM somewhere.

If it makes sense, maybe the version bump, google-chrome, and chromium fixes should come together.
