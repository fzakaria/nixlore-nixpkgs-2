From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudfoundry-cli: 7.2.0 -> 7.3.0
Date: Sat, 21 Aug 2021 06:45:06 +0000
Message-ID: <135010.r735473252@nixpkgs.nixlore.dev>
In-Reply-To: <135010@nixpkgs.nixlore.dev>
References: <135010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135010#pullrequestreview-735473252
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks okay for me.

> - This golang bump introduces a requirement for a SAN (Subject Alternative Name) in certificates used CF. Read more about this change here
> - Change CLI strategy for streaming logs from log cache, delaying when messages aren't found by 250 MS to decrease excessive load on log cache
> - Add --wait to run-task
> - Two spaces indent for json
> - Add support for quotas to be given in TBs
> - Support TLS 1.3
> - Stack being overriden on cf push
> - V7 services do not poll empty jobs
> - Cancel deployment v7 push on failure
> - Special characters are not HTML encoded

**Not a user of this**, tested with trivial commands like `cf --help` and `cf --version` the output looks  good for me.

![](https://user-images.githubusercontent.com/20080233/130313088-c561451a-c5f0-4f8d-817f-5610d4c155b0.png)
