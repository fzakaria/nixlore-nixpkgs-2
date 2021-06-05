From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sat, 05 Jun 2021 05:00:36 +0000
Message-ID: <125600.c855184063@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855184063
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added a NixOS test in my PR. It might be a good idea to make it take multiple kernels as a parameter? There were concerns about `adb` license, raised in the comments, but to me it looks like that is free? Also the test seems slightly flakey to me, not sure if that is a memory issue or what, but maybe you have some insight into that.
