From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.0.2 -> 2.0.3
Date: Fri, 12 Feb 2021 15:30:51 +0000
Message-ID: <112910.c778263726@nixpkgs.nixlore.dev>
In-Reply-To: <112910@nixpkgs.nixlore.dev>
References: <112910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112910#issuecomment-778263726
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I'm using `kernelAtLeast` and `kernelOlder` now to mark ZFS broken on unsupported kernels (supported are 3.10 to 5.10).  What do you think?
