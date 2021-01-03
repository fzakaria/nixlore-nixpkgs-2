From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: Split out "bin" and "man" outputs
Date: Sun, 03 Jan 2021 22:44:34 +0000
Message-ID: <97070.c753686903@nixpkgs.nixlore.dev>
In-Reply-To: <97070@nixpkgs.nixlore.dev>
References: <97070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97070#issuecomment-753686903
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Are there any advantages in making `lib` the default output? I feel like the default output should be `bin`.
* Can you submit the Makefile patch [upstream](https://github.com/kristapsdz/lowdown) as well?
* Out of curiosity: How does the additional output help? Also: Wouldn't it be empty in the linked flake?
