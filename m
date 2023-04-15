From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.4 -> 1.7.5
Date: Sat, 15 Apr 2023 15:13:51 +0000
Message-ID: <224150.c1509868505@nixpkgs.nixlore.dev>
In-Reply-To: <224150@nixpkgs.nixlore.dev>
References: <224150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224150#issuecomment-1509868505
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thanks for all your tips @SomeoneSerge. The R library is finally building, and I tested against several versions of CUDA. The libstdc++ interactions with CUDA are something I hadn't seen before, and I really appreciate what you're doing with CUDA. I'll have another look at the build once #226165 is ready for a test.

This PR is ready for merge.
