From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Fri, 25 Feb 2022 13:53:46 +0000
Message-ID: <153896.c1050872711@nixpkgs.nixlore.dev>
In-Reply-To: <153896@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#issuecomment-1050872711
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew @SuperSandro2000 >
`python39Packages.zcs` (and thus `python39Packages.bpycv`) [fails to build on Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/python39Packages.zcs.x86_64-linux) ever since this was merged.
A problem with the tests it seems.
