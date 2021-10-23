From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] containerd: 1.5.4 -> 1.5.7
Date: Sat, 23 Oct 2021 11:00:50 +0000
Message-ID: <142356.c950135220@nixpkgs.nixlore.dev>
In-Reply-To: <142356@nixpkgs.nixlore.dev>
References: <142356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142356#issuecomment-950135220
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though, looking at the release's diff, it looks like that's probably down to the fix itself - changing the permission bits on files. So I don't know if there's much that could have been done to mitigate this short of having stronger normalization.
