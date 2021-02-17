From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cvxpy: 1.1.8 -> 1.1.10
Date: Wed, 17 Feb 2021 16:45:43 +0000
Message-ID: <113412.c780690769@nixpkgs.nixlore.dev>
In-Reply-To: <113412@nixpkgs.nixlore.dev>
References: <113412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113412#issuecomment-780690769
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can remove `nose` from `checkInputs` given the changelog.

Also `six` (not used) and `multiprocess` (only used in examples).
