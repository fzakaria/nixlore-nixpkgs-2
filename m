From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deno no longer working on darwin due to tinycc being broken
Date: Thu, 08 Sep 2022 11:23:12 +0000
Message-ID: <181982.c1240583987@nixpkgs.nixlore.dev>
In-Reply-To: <181982@nixpkgs.nixlore.dev>
References: <181982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181982#issuecomment-1240583987
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR **does** resolve the issue, see the comments towards the bottom to pull in the fix early

The unstable channel hasn't progressed for [6 days](https://status.nixos.org/grafana/d/LhIq8iLWk/channel-updates?orgId=1&refresh=1m&from=now-7d&to=now) and not in scope for this issue

~I will open a backport ticket for 22.05 though~ actually `22.05` is on `1.22.0` which is unaffected by this issue
