From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 10:12:51 +0000
Message-ID: <240982.rc1249408196@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249390343@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249390343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249408196
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -18,6 +18,8 @@
>  
>  - [sitespeed-io](https://sitespeed.io), a tool that can generate metrics (timings, diagnostics) for websites. Available as [services.sitespeed-io](#opt-services.sitespeed-io.enable).
>  
> +- [Jool](https://nicmx.github.io/Jool/en/index.html), an Open Source implementation of IPv4/IPv6 translation on Linux. Available as [networking.jool.enable](#opt-networking.jool.enable).

And on the homepage they say

> Jool is an Open Source [SIIT and NAT64](https://nicmx.github.io/Jool/en/intro-xlat.html) for Linux.

I don't think what they say on the intro page is very clear, but it is fine *there*, since you're already on their homepage. I consider it somewhat like slang, that you can use inside a group that is familiar with the subject matter.

The NixOS release notes likely aren't that. From my experience, I can say that this would get rewritten by the release editors before release. Ideally, we can do that now, since we have more context.
