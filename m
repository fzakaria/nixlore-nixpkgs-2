From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/plasma5: 5.25.2 -> 5.25.3
Date: Tue, 12 Jul 2022 20:28:12 +0000
Message-ID: <181250.c1182470810@nixpkgs.nixlore.dev>
In-Reply-To: <181250@nixpkgs.nixlore.dev>
References: <181250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181250#issuecomment-1182470810
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the heads up, @hqurve . I was already testing the PR manually, and noticed this issue. The `plasma-workspace-5.25.3.1` package got released to address this specific issue, and I bumped `srcs.nix` to it manually. It's working fine here now, already tested, if you or @peterhoeg could review, please, even though #180967 didn't even hit `unstable` yet, but it should be fine.
