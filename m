From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: allow overriding attributes
Date: Sat, 18 Feb 2023 11:50:59 +0000
Message-ID: <216855.c1435651442@nixpkgs.nixlore.dev>
In-Reply-To: <216855@nixpkgs.nixlore.dev>
References: <216855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216855#issuecomment-1435651442
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the issue might be caused by a similar reason, and I'd agree it's a common pitfall for new users, but I'd say most docs/tutorials point out the src update requirement. I think the core issue is that you need to come up with special tricks like overriding `buildGraalvmNativeImage` with `override` which is not something a newbie can figure out by themselves for sure, unlike the `src` thing.

I'm busy today but I can try tomorrow.
