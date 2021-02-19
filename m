From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 0.9.3 -> 0.9.4
Date: Fri, 19 Feb 2021 09:05:34 +0000
Message-ID: <113670.c781938600@nixpkgs.nixlore.dev>
In-Reply-To: <113670@nixpkgs.nixlore.dev>
References: <113670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113670#issuecomment-781938600
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please do not remove the ofborg internal error even if it succeeded. Someone who manages ofborg probably should check why it failed.

I'd assume that Graham keeps ofborg logs. After all, these labels are set, so I'd assume that this is also logged. Keeping the label is only confusing for potential reviewers, since the last evaluation did succeed.
