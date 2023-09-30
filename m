From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdma-core: split outputs -> out, man, dev
Date: Sat, 30 Sep 2023 18:36:03 +0000
Message-ID: <258214.r1651735164@nixpkgs.nixlore.dev>
In-Reply-To: <258214@nixpkgs.nixlore.dev>
References: <258214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258214#pullrequestreview-1651735164
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please order commits as to not break git bisect. (splitting the outputs should be the last commit, when the dependees are compatible with the change.)
