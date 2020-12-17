From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlite-utils: depend on sqlite-fts4
Date: Thu, 17 Dec 2020 01:08:53 +0000
Message-ID: <104253.c747138758@nixpkgs.nixlore.dev>
In-Reply-To: <104253@nixpkgs.nixlore.dev>
References: <104253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104253#issuecomment-747138758
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run your example and I can confirm that this is working. Should we merge this now or wait for an upstream to fix the failing test? I'll leave this decision to whoever will be assigned to merge this, since I'm not yet well-versed in Nixpkgs policies, but if I were to decide, I'd err on the side of merging, as the functionality seems to be working as intended (as far as demonstrated by the remaining enabled tests and the manual test case described here).

/status needs_merger
