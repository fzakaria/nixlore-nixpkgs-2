From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: allow bigger kernels to boot on raspberry pi
Date: Mon, 11 Jan 2021 01:24:37 +0000
Message-ID: <108975.r564923945@nixpkgs.nixlore.dev>
In-Reply-To: <108975@nixpkgs.nixlore.dev>
References: <108975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108975#pullrequestreview-564923945
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't know how to judge if the values can be problematic, but at a glance it looks alright: they're all increased by `0x800000` (except the kernel), so they all moved up in unison.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
