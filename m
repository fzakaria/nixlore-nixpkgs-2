From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Thu, 09 Nov 2023 09:02:20 +0000
Message-ID: <233628.c1803415128@nixpkgs.nixlore.dev>
In-Reply-To: <233628@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#issuecomment-1803415128
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg hasn't given me the aarch64 builds for days, so I'm just going to merge.  I've tested locally on x86_64-linux and aarch64-linux, and IIRC mesa is broken on Darwin anyway.  In the unlikely event there are failures, we'll catch them in staging.
