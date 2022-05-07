From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: warn users that drmSupport=false argument does nothing
Date: Sat, 07 May 2022 11:48:18 +0000
Message-ID: <171929.c1120195683@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929#issuecomment-1120195683
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the problem is that EME is just not supported on aarch64 on Linux, and that's why setting the option at all fails for you.

> I can build w and w/o drmSupport on x86_64-linux, so this is just a target specific limitation that has existed for a long time.

Let's set aarch64 aside for a second, I regret mentioning it.  I only brought that up because it's how I noticed this problem in the first place.
