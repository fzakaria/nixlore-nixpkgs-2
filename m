From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: prefix number with underscore
Date: Tue, 18 Aug 2020 05:10:51 +0000
Message-ID: <95553.c675253586@nixpkgs.nixlore.dev>
In-Reply-To: <95553@nixpkgs.nixlore.dev>
References: <95553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95553#issuecomment-675253586
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be clear about the current status of actions: we can't use them at the moment.

We were using two actions but they were removed because they caused too much disruption. We're now waiting for a couple of things to be resolved before we try them again, I don't really have a timeframe for when that will happen.

I'd want to have those actions running for a couple of weeks without causing any problems before we start adding more.

I see this PR as a slight improvement over the status quo even without a way of enforcing it, I don't think having a check should be a blocker.
