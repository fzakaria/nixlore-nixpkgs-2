From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 2.65c -> 2.66c
Date: Sun, 13 Sep 2020 11:04:52 +0000
Message-ID: <94680.c691656835@nixpkgs.nixlore.dev>
In-Reply-To: <94680@nixpkgs.nixlore.dev>
References: <94680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94680#issuecomment-691656835
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated this further and that does seem to be the case: #97688

Wonder if we should try disabling the ubsan/asan tests for i686.
