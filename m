From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Fri, 08 Dec 2023 18:58:57 +0000
Message-ID: <179962.c1847674030@nixpkgs.nixlore.dev>
In-Reply-To: <179962@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#issuecomment-1847674030
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the current reduction of `postgresql.out` (18%: 287.8M → 236.5M → 235.5M) is not as pronounced as the last one (26%: 327.3M → 292.6M → 243.4M).

So unless there were some regressions, the commit splitting the `dev` output may not be worth the added complexity now.
