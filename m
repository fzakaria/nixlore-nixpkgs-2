From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.scmrepo: 0.1.9 -> 0.1.12
Date: Tue, 21 Feb 2023 07:52:42 +0000
Message-ID: <217460.c1437995671@nixpkgs.nixlore.dev>
In-Reply-To: <217460@nixpkgs.nixlore.dev>
References: <217460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217460#issuecomment-1437995671
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217460` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- dvc
- dvc-with-remotes
- python311Packages.scmrepo

  1 package built:

- python310Packages.scmrepo

For Python 3.11 we need `gpgme` which is in `staging`.
