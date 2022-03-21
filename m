From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable BPF_UNPRIV_DEFAULT_OFF in 5.15
Date: Mon, 21 Mar 2022 13:00:53 +0000
Message-ID: <165043.r915701166@nixpkgs.nixlore.dev>
In-Reply-To: <165043@nixpkgs.nixlore.dev>
References: <165043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165043#pullrequestreview-915701166
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yep, I'm not seeing

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=8a03e56b253e9691c90bc52ca199323d71b96204

in

https://github.com/torvalds/linux/blob/v5.15/kernel/bpf/Kconfig#L65-L73

but is in

https://github.com/torvalds/linux/blob/v5.16/kernel/bpf/Kconfig#L65-L80

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
