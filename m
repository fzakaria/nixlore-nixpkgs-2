From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.executing: 0.8.2 -> 1.2.0
Date: Sun, 20 Nov 2022 18:46:46 +0000
Message-ID: <202076.r1187305666@nixpkgs.nixlore.dev>
In-Reply-To: <202076@nixpkgs.nixlore.dev>
References: <202076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202076#pullrequestreview-1187305666
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for making this change!

Can you retarget this to the staging branch, following [these instructions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging)?

I'm not sure if `executing` itself triggers enough rebuilds to require it, but its dependency asttokens seems to have.

This will be needed by https://github.com/NixOS/nixpkgs/issues/198533 (for general context).
