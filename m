From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.4 -> 1.7.5
Date: Wed, 05 Apr 2023 14:14:06 +0000
Message-ID: <224150.c1497564197@nixpkgs.nixlore.dev>
In-Reply-To: <224150@nixpkgs.nixlore.dev>
References: <224150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224150#issuecomment-1497564197
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge - thanks for the suggestions. Not sure if I used nixpkgs-review correctly there. I tried updating from the master branch and using #223664, but now I'm having trouble building cudaPackages on my machine. The nixpkgs-review didn't seem to publish the error, but I'll try to share manually soon. xgboost 1.7.5 now requires 11.8, which I'm setting in this PR. I'll keep an eye on CUDA and give this another go soon.
