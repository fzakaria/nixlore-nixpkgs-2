From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: fix build on i686, use clickable homepage
Date: Sat, 12 Nov 2022 22:02:24 +0000
Message-ID: <200916.c1312581256@nixpkgs.nixlore.dev>
In-Reply-To: <200916@nixpkgs.nixlore.dev>
References: <200916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200916#issuecomment-1312581256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't especially if it is some c specific memory overflow because I do not know anything about C except that you need to manually do memory management and there are lots of bugs about that. ``-Werror`` is for upstream developers and we drop it often because over time the build can fail especially if upstream also added ``-Wall``.
