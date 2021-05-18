From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] glibc: restore version passthru
Date: Tue, 18 May 2021 21:39:23 +0000
Message-ID: <123548.c843581662@nixpkgs.nixlore.dev>
In-Reply-To: <123548@nixpkgs.nixlore.dev>
References: <123548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123548#issuecomment-843581662
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the staging cycles introduced a small regression with the glibc versions which are occasionally consumed by other derivations (and configure scripts). We could probably have held this off for one more cycle but IMHO we should fix things that break before merging the staging branch into master.
