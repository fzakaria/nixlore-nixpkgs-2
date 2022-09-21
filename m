From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_8_16: 8.16+rc1 -> 8.16.0
Date: Wed, 21 Sep 2022 12:24:28 +0000
Message-ID: <189997.c1253633722@nixpkgs.nixlore.dev>
In-Reply-To: <189997@nixpkgs.nixlore.dev>
References: <189997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189997#issuecomment-1253633722
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've noticed that the backport failed, but I'm not sure (and didn't have time to dig) how to fix the conflict because it is due to #176253, which changed the way fetchzip unpacks the sources but is too large to be backported. Thus, I don't know what hash to put. Maybe the solution is to just use the new hash and count on the fact that the sources will be in cache.
