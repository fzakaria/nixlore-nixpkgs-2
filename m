From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: default to zig 0.11
Date: Wed, 09 Aug 2023 17:29:52 +0000
Message-ID: <248153.r1570212870@nixpkgs.nixlore.dev>
In-Reply-To: <248153@nixpkgs.nixlore.dev>
References: <248153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248153#pullrequestreview-1570212870
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Though I think we can consider also adding `zig_0_10Hook`, or simply adding `setupHook` to all `zig` expressions, and use simply `zig` instead of `zigHook` in all of these expressions.
