From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: fix non-deterministic fail of test-collection
Date: Sat, 18 Mar 2023 11:39:43 +0000
Message-ID: <215584.c1474822665@nixpkgs.nixlore.dev>
In-Reply-To: <215584@nixpkgs.nixlore.dev>
References: <215584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215584#issuecomment-1474822665
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it though? That branch is only executed if `timeout_multiplier is None`, but we set it to zero, which should disable timeout entirely.

I don't know. Feel free to check.
