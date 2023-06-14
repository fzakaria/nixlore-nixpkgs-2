From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: fix build with updated Darwin stdenv
Date: Wed, 14 Jun 2023 01:43:48 +0000
Message-ID: <234868.c1590313403@nixpkgs.nixlore.dev>
In-Reply-To: <234868@nixpkgs.nixlore.dev>
References: <234868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234868#issuecomment-1590313403
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux is showing 473 updates when I run `nixpkgs-review` there. I assume reason is the addition of the `postPatch` attribute even though it evaluates to an empty string.

I’d been using 500+ rebuilds as my threshold for staging versus master. If that’s too low, I can retarget.
