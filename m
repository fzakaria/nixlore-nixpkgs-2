From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix nss module
Date: Mon, 05 Oct 2020 17:26:12 +0000
Message-ID: <99530.c703774735@nixpkgs.nixlore.dev>
In-Reply-To: <99530@nixpkgs.nixlore.dev>
References: <99530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99530#issuecomment-703774735
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think resolved's mDNS support is on by default, is it? The per-link setting defaults to off. I have Avahi enabled without touching resolved's settings and it works fine.

In any case, this PR just means that Avahi will preferred over resolved for mDNS resolution if both are enabled.
