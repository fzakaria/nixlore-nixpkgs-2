From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: Factor out version specific attrs
Date: Sat, 20 Feb 2021 17:06:56 +0000
Message-ID: <113796.c782716125@nixpkgs.nixlore.dev>
In-Reply-To: <113796@nixpkgs.nixlore.dev>
References: <113796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113796#issuecomment-782716125
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not too familiar with `nixpkgs-review` but it looks like reverse dependencies are all building? Maybe I've done something wrong since previously it looked like there were some packages other than or-tools that couldn't have abseil-cpp upgraded: https://github.com/NixOS/nixpkgs/pull/107846#issuecomment-762076560

---

Result of `nixpkgs-review pr 113796` [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built:

- abseil-cpp
- abseil-cpp-20200225-3
- bear
- murmur (murmur_git)
- or-tools
- python37Packages.ortools
- python38Packages.ortools
- python39Packages.ortools
- qv2ray
- rippled
- rippled-validator-keys-tool
