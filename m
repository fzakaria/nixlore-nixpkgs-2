From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] libxc: fix darwin build
Date: Thu, 02 Dec 2021 17:30:14 +0000
Message-ID: <148229.c984842526@nixpkgs.nixlore.dev>
In-Reply-To: <148229@nixpkgs.nixlore.dev>
References: <148229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148229#issuecomment-984842526
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see it times out on `aarch64-linux`, which may be a limitation of OfBorg, but on `aarch64-darwin` there seems to be a bigger problem.
