From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05]: Updates to cargo-deny
Date: Tue, 15 Aug 2023 07:47:37 +0000
Message-ID: <249045.c1678545048@nixpkgs.nixlore.dev>
In-Reply-To: <249045@nixpkgs.nixlore.dev>
References: <249045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249045#issuecomment-1678545048
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whats the driving force for backporting this update to stable? Just to keep it up to date?

Yep exactly. As it's a patch release, it shouldn't break anyone but only fix bugs, so I figured we might want it.

But on the other hand it seems a lot of hassle, and I suspect that most rust+nix users use flakes and can import cargo-deny from unstable as well. So I'd say lets close this as a "wont do".
