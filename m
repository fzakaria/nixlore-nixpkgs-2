From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sord: unstable-2021-01-12 -> 0.16.14
Date: Wed, 12 Oct 2022 21:25:51 +0000
Message-ID: <194796.c1276753263@nixpkgs.nixlore.dev>
In-Reply-To: <194796@nixpkgs.nixlore.dev>
References: <194796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194796#issuecomment-1276753263
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat ~~wouldn't it make more sense to put `serd` into `propagatedBuildInputs` of `sord` then?~~

Oh wait, it already is, do you have any idea why `muse` doesn't pick that up properly?
