From: "sophrosyne97" <sophrosyne97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinball: fix build error
Date: Tue, 25 May 2021 03:18:01 +0000
Message-ID: <124304.c847497773@nixpkgs.nixlore.dev>
In-Reply-To: <124304@nixpkgs.nixlore.dev>
References: <124304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124304#issuecomment-847497773
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't build for me unless I pull in automake directly; it depends on aclocal and cannot find it through autoreconfHook for some reason, and the build fails if I don't have automake.
