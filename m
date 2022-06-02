From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spidermonkey_91: remove platform restriction
Date: Thu, 02 Jun 2022 19:19:00 +0000
Message-ID: <172376.c1145225997@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376#issuecomment-1145225997
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnjameswhitman Looking at your research, it seems to me like I shouldn't have tried to use xcbuildHook since other distributions are counting on xcode related things present but let moz build setup wrap them. I would be very happy to be able to use a very pure LLVM setup on all platforms as it would be universal, but I think moz developers setup gcc on linux, VS on ms, etc, so it might be more challenging to maintain this difference from what they test most.
