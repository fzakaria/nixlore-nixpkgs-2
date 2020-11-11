From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine{Unstable,Staging}: 5.20 -> 5.21 / wineStable: 5.0.2 -> 5.0.3 / airwave: mark as broken
Date: Wed, 11 Nov 2020 16:58:36 +0000
Message-ID: <103233.c725538848@nixpkgs.nixlore.dev>
In-Reply-To: <103233@nixpkgs.nixlore.dev>
References: <103233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103233#issuecomment-725538848
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with not updating the sdk / marking airwave as broken.

But weirdly, the previous version used in nixpkgs seems to available still at https://www.steinberg.net/sdk_downloads/vstsdk366_27_06_2016_build_61.zip . So we could also *revert* back to that and put a comment. But it seems like a losing battle.
