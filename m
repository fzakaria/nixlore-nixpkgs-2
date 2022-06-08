From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/localtimed: hopefully fix geoclue
Date: Wed, 08 Jun 2022 14:37:09 +0000
Message-ID: <175831.c1150006788@nixpkgs.nixlore.dev>
In-Reply-To: <175831@nixpkgs.nixlore.dev>
References: <175831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175831#issuecomment-1150006788
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dschrempf They removed the agent because it was buggy.

We have to either:
1. Figure out how to disable agents for geoclue, which would mean any application can query your location.

or

2. Figure out how to run a geoclue agent for the `localtime` user.
