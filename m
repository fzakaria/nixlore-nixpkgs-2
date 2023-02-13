From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: 3.3.8 -> 3.7.3
Date: Mon, 13 Feb 2023 06:51:35 +0000
Message-ID: <215754.c1427434498@nixpkgs.nixlore.dev>
In-Reply-To: <215754@nixpkgs.nixlore.dev>
References: <215754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215754#issuecomment-1427434498
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/a2436fc54d519c0e40de9588e34e3362bf16916a introduced  arm64 on nixos. If I'm correct, this only affects that? 

Although it would be a pretty bad solution, we could temporarily disable it until upstream fixes this issue.

Another solution would be to throw a never flutter version on the NUR until this gets fixed
