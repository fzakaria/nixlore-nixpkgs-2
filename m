From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] logrotate: fix CVE-2022-1348
Date: Thu, 26 May 2022 10:22:59 +0000
Message-ID: <174584.c1138384026@nixpkgs.nixlore.dev>
In-Reply-To: <174584@nixpkgs.nixlore.dev>
References: <174584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174584#issuecomment-1138384026
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just created a small working diff based on the two upstream commits. I have tested the patched logrotate version on a 21.11 system successfully. Logrotate automatically detects and fixes the insecure permissions.

@ajs124: Would you please take another look? Thanks.
