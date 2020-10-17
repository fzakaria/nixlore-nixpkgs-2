From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pymc3: fix build, init pythonPackages.fastprogress at 1.0.0
Date: Sat, 17 Oct 2020 20:32:01 +0000
Message-ID: <99587.c711076421@nixpkgs.nixlore.dev>
In-Reply-To: <99587@nixpkgs.nixlore.dev>
References: <99587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99587#issuecomment-711076421
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fun situation - the issues holding up this PR have been resolved, but in that time, the dependency `tensorflow` has been broken in `master`. So testing this PR is difficult. But the reason I _actually_ want it merged is because I need to backport it to 20.09, where it will be able to _actually_ fix `pymc3`. I promise.

So, seeing as `pymc3` was previously broken anyway, I wonder if anyone would find it in their hearts to "just trust me".
