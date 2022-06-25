From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: 0.8.3 -> 0.9.1
Date: Sat, 25 Jun 2022 18:00:02 +0000
Message-ID: <177545.c1166335004@nixpkgs.nixlore.dev>
In-Reply-To: <177545@nixpkgs.nixlore.dev>
References: <177545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177545#issuecomment-1166335004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added a `withLdap` option which is `true` by default. Is this good or should it be disabled by default?
> This is the first time I'm adding such an option, so I'm not sure how this is usually handled.

Why do we need the option at all? Just compile it in all the time.
