From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernels 2021-06-28
Date: Wed, 30 Jun 2021 16:38:14 +0000
Message-ID: <128538.c871561090@nixpkgs.nixlore.dev>
In-Reply-To: <128538@nixpkgs.nixlore.dev>
References: <128538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128538#issuecomment-871561090
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardened patches are always a week or even more late. I like the idea of separating those, this way we can keep at least upstream kernel up to date and minimize delays. It doesn't look good to me to cherry-pick patches from different releases and mix those, as it creates confusion for the next person who is going to submit a PR with update. Ideally I'd love to have a strategy that allows fast version updates to keep up at least with upstream.
