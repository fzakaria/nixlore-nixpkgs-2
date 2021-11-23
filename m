From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-geoip: init at 202112090029
Date: Tue, 23 Nov 2021 02:03:45 +0000
Message-ID: <147010.c976100379@nixpkgs.nixlore.dev>
In-Reply-To: <147010@nixpkgs.nixlore.dev>
References: <147010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147010#issuecomment-976100379
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the same as the one bundled in v2ray. I think it is more appropriate to replace that one with this, and would cover that in a later pr. The reason for a separate package is that those assets are usable outside the context of v2ray (as in other proxy clients), and the current expressions makes it hard to do so.
