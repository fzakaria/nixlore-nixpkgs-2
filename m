From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Sat, 18 Feb 2023 12:53:31 +0000
Message-ID: <215316.c1435663579@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1435663579
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we mark `fragments` as broken? It's trying to patch `transmission` which fails to apply now. (otherwise it would build but no idea if it would work)

It doesn't: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1422906062

I tried updating it to the current release (2.1)  and dropping the patch, because AFAIR the patch only makes it so that transmission properly exits on a certain signal, which I think it does without patching with this release.
