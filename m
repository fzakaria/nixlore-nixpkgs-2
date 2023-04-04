From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: remove hard-coded `allow-query` config setting
Date: Tue, 04 Apr 2023 08:18:58 +0000
Message-ID: <221108.c1495544770@nixpkgs.nixlore.dev>
In-Reply-To: <221108@nixpkgs.nixlore.dev>
References: <221108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221108#issuecomment-1495544770
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrobbetts, do you know why @Ma27 had to add an explicit allow-query in that test? It seems like that should not have been necessary?

> Perhaps it helps to show the problem I actually had: [4f4c56d](https://github.com/NixOS/nixpkgs/commit/4f4c56d2f13c8b2ecb07d48d2d4552f7542412c5)
> 
> After merging in `master` the test didn't work anymore and this commit fixed the test.
