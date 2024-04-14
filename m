From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce: `bgSupport = !noDesktop`
Date: Sun, 14 Apr 2024 06:04:47 +0000
Message-ID: <194294.c2053923204@nixpkgs.nixlore.dev>
In-Reply-To: <194294@nixpkgs.nixlore.dev>
References: <194294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194294#issuecomment-2053923204
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's do this. With https://github.com/NixOS/nixpkgs/commit/78d83650df6e6fbb0f94749787b89817c4269c8b this should be quite safe and users can still easily opt-out the change by switching to plain [excludePackages](https://github.com/NixOS/nixpkgs/pull/245105/commits/1c5e23c40559f0711b3a5b5ee94c230a5c852683). Tested on xfce+i3.

@ofborg test xfce
