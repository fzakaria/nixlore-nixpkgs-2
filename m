From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.5.3 -> 1.6.1
Date: Sun, 22 Aug 2021 01:36:09 +0000
Message-ID: <132164.c903199371@nixpkgs.nixlore.dev>
In-Reply-To: <132164@nixpkgs.nixlore.dev>
References: <132164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132164#issuecomment-903199371
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't run into that issue and am not particularly inclined to try to pin all those packages. Since the package is already broken, one possibility is to merge this PR and mark the package as broken. Users who acknowledge that it might not work can override the broken attribute and use it anyway.
