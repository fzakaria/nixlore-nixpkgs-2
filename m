From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 2.0.0 -> 2.0.6
Date: Fri, 05 Aug 2022 21:54:56 +0000
Message-ID: <182917.c1206935723@nixpkgs.nixlore.dev>
In-Reply-To: <182917@nixpkgs.nixlore.dev>
References: <182917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182917#issuecomment-1206935723
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 As discussed in https://github.com/NixOS/nixpkgs/pull/185079 and elsewhere the policy is for PRs targeting master to go from "green to green". That means no downstream failures. Therefore, errant PRs should be reverted if they are found to cause failures. 

The burden of maintenance should not be unfairly thrust upon downstream maintainers (@jyp and @abbradar in this case), esp. when committing straight to master.

> Collecting this information took me no more than 5 minutes and something reasonable to expect from a maintainer.

Agreed, and that's why it is reasonable to expect it to be done by the authors/mergers of this PR prior to merging.
