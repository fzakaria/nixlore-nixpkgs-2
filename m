From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Thu, 17 Aug 2023 20:00:44 +0000
Message-ID: <247475.c1682897490@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1682897490
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to add that the difficult point here is that 2.15 was already broken (ssh with control master didn't work).

I think your point makes sense when 2.15 is stable and working. The hard thing is that when it's not working so well in the first place, do we risk a bug with a newer version or just leave everyone with the known bug. I think that is why this version was pushed so fast.
