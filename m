From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.24-unstable-2022-11-24 -> 1.24-unstable-2023-03-02
Date: Sat, 11 Mar 2023 23:45:03 +0000
Message-ID: <220741.c1465051226@nixpkgs.nixlore.dev>
In-Reply-To: <220741@nixpkgs.nixlore.dev>
References: <220741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220741#issuecomment-1465051226
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this is only used to build the kernel, we should merge it along with stable kernel updates to avoid excess rebuilds.

Should this go to staging then? I never understand how this all works, happy with the upgrade itself if whoever merges this is ok on the process.

> I'm not sure what to do about stable, since we'll want to backport the new kernel there…

Not much choice other than backporting this as well; it's just used as part of the build process so I don't see the point of adding it as a separate package and I'd just cherry-pick this patch.

I'll ask Arnaldo what's the hold up for 1.25, I was expecting it before the 6.2 release..
