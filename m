From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] poetry2nix: 1.21.0 -> 1.23.0
Date: Tue, 28 Dec 2021 01:33:36 +0000
Message-ID: <152397.r840607759@nixpkgs.nixlore.dev>
In-Reply-To: <152397@nixpkgs.nixlore.dev>
References: <152397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152397#pullrequestreview-840607759
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you cherry-pick the commits instead?

https://github.com/NixOS/nixpkgs/pull/152184
https://github.com/NixOS/nixpkgs/pull/152310

This will make it easier to track for possible issues.

Remember to use `git cherry-pick -x <commit-hash>` so we can have the original commit hash on the cherry-pick commit description
