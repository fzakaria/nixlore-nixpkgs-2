From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] Backport ZFS update in preparation for 5.10 bump
Date: Mon, 11 Jan 2021 00:03:48 +0000
Message-ID: <108944.c757567638@nixpkgs.nixlore.dev>
In-Reply-To: <108944@nixpkgs.nixlore.dev>
References: <108944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108944#issuecomment-757567638
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you mean. It seems there is an issue with how the test is evaluated. Regardless of `enableUnstable`, Nix tries to pull in `zfsStable`
