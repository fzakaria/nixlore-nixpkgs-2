From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: remove chromaprint
Date: Thu, 08 Sep 2022 07:47:12 +0000
Message-ID: <190213.c1240352295@nixpkgs.nixlore.dev>
In-Reply-To: <190213@nixpkgs.nixlore.dev>
References: <190213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190213#issuecomment-1240352295
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That issue is part of it. It's basically a lot of changes in mistune v2 that has broken many downstream consumers. We used to carry the old version in tandem with v2, but it was dropped as it's insecure. There are a few competing forks but no proper path forward. `m2r`is already flagged as broken in its current version with mistune >= 2.0 so chromaprint is transitively broken. Don't see a reason to tag it explicitly.
