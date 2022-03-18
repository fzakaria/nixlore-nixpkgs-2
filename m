From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] development/libraries/glibc: work around glibc tuple-parsing bug
Date: Fri, 18 Mar 2022 06:17:26 +0000
Message-ID: <163401.c1072066418@nixpkgs.nixlore.dev>
In-Reply-To: <163401@nixpkgs.nixlore.dev>
References: <163401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163401#issuecomment-1072066418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused as to why ofborg says this needs 5001+ rebuilds.  The added `extraConfigFlags` is clearly guarded by a condition that is false for all of ofborg's evaluations.
