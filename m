From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pjsip: split outputs to reduce closure
Date: Mon, 03 Aug 2020 12:58:35 +0000
Message-ID: <94560.c668008142@nixpkgs.nixlore.dev>
In-Reply-To: <94560@nixpkgs.nixlore.dev>
References: <94560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94560#issuecomment-668008142
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it works and also for downstream dependencies, I think dynamic linking should be preferred. The more reuse the better and the dependencies are explicit.
