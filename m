From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: fix tests
Date: Sat, 21 Jan 2023 14:23:46 +0000
Message-ID: <211854.c1399261096@nixpkgs.nixlore.dev>
In-Reply-To: <211854@nixpkgs.nixlore.dev>
References: <211854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211854#issuecomment-1399261096
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm exactly on `x86_64-linux`, which makes the situation more confusing. (And ofborg is also fine with it?)

@NickCao Well, looks like Hydra is also fine. It also looks that the failing tests are not deterministic, as I got them to pass once, and then by building again it failed. That's probably also why git bisect wrongly accused your PR.
