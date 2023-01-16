From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.19.0 -> 0.20.0
Date: Mon, 16 Jan 2023 19:24:22 +0000
Message-ID: <210498.c1384467029@nixpkgs.nixlore.dev>
In-Reply-To: <210498@nixpkgs.nixlore.dev>
References: <210498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210498#issuecomment-1384467029
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh, I'm more surprised it works on Linux. The curl dependency is not Darwin-specific. Perhaps curl is propagated from somewhere on Linux?

I added a commit here that builds & runs on aarch64-darwin: https://github.com/NixOS/nixpkgs/compare/master...stephank:nixpkgs:gitoxide-0.20
