From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: include the "unix" cargo feature if targetPlatform isUnix
Date: Wed, 18 Nov 2020 16:36:17 +0000
Message-ID: <104179.c729799542@nixpkgs.nixlore.dev>
In-Reply-To: <104179@nixpkgs.nixlore.dev>
References: <104179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104179#issuecomment-729799542
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah-ha! Of course. This is 0.10. We redid our release process for 0.11. https://github.com/timberio/vector/blob/a46a2e488d353eff2b476fd9984304cbe2f67424/src/sources/mod.rs#L14-L15

So yes, for 0.10 you'll need unix here to get the `journald` source. For 0.11 you can remove this feature.
