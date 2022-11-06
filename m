From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Sun, 06 Nov 2022 11:05:26 +0000
Message-ID: <199830.c1304775069@nixpkgs.nixlore.dev>
In-Reply-To: <199830@nixpkgs.nixlore.dev>
References: <199830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830#issuecomment-1304775069
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Kloenk/flokli: sorry for the review request, this is just a PR based on top of the recent systemd update that got into staging recently and I've picked up that commit for testing, we're not touching systemd here. The discussion about whether it should have included the libbpf1 update this late for 22.11 or not might be relevant though -- we can still revert back to libbpf 0.8 if appropriate. Given the new code it the libbpf 1 version is slightly cleaner so I'd prefer to keep it the currently merged way, and that's what got more tests, but both should work.)
