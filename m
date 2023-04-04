From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: remove hard-coded `allow-query` config setting
Date: Tue, 04 Apr 2023 06:46:27 +0000
Message-ID: <221108.c1495435249@nixpkgs.nixlore.dev>
In-Reply-To: <221108@nixpkgs.nixlore.dev>
References: <221108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221108#issuecomment-1495435249
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it helps to show the problem I actually had: https://github.com/NixOS/nixpkgs/pull/140669/commits/4f4c56d2f13c8b2ecb07d48d2d4552f7542412c5

After merging in `master` the test didn't work anymore and this commit fixed the test. I relied on the behavior with this option being configured and because it got removed from this module[1] I had to set it on my own to restore the behavior I was relying on.

[1] To avoid misunderstandings: I think this change is perfectly reasonable, but to avoid surprises for others with the same problem I think it shold be documented.
