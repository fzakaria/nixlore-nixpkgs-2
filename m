From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2023-09-02
Date: Sat, 02 Sep 2023 09:30:30 +0000
Message-ID: <252898.r1608038581@nixpkgs.nixlore.dev>
In-Reply-To: <252898@nixpkgs.nixlore.dev>
References: <252898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252898#pullrequestreview-1608038581
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

5.10.192 is known to be broken (i.e. it doesn't compile, see https://github.com/NixOS/nixpkgs/pull/252605#issuecomment-1701695292, https://github.com/NixOS/nixpkgs/pull/251929#issuecomment-1699817670), so please remove the linux-rt 5.10 update here.

Other than that, diff LGTM, currently building & testing all kernels :)
