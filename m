From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwufetch: Aborts with buffer overflow
Date: Thu, 21 Sep 2023 22:15:30 +0000
Message-ID: <256531.c1730370765@nixpkgs.nixlore.dev>
In-Reply-To: <256531@nixpkgs.nixlore.dev>
References: <256531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256531#issuecomment-1730370765
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like an issue with the package, so in that case it's always a better idea to post an issue there.

And it looks like there already has one: https://github.com/TheDarkBug/uwufetch/issues/235

So it seems that a workaround for now is to use the `libfetch-rewrite` branch. You can create an overlay for the package and change the src to that.
