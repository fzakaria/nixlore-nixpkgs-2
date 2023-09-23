From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.nixpkgs-check-by-name: Make tests thread safe
Date: Sat, 23 Sep 2023 21:11:47 +0000
Message-ID: <256913.c1732410267@nixpkgs.nixlore.dev>
In-Reply-To: <256913@nixpkgs.nixlore.dev>
References: <256913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256913#issuecomment-1732410267
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would like to get @vcunat or @mweinelt's thoughts on this though, because we can't really have a test case to make sure it's deterministic. But that's kind of what Hydra does by building it many times over time and many systems. We'll be able to see any random failures in Hydra's history for this package. So I think this should be fine.
