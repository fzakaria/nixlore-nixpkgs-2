From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: support cross compile
Date: Tue, 10 May 2022 06:42:43 +0000
Message-ID: <171670.c1121991227@nixpkgs.nixlore.dev>
In-Reply-To: <171670@nixpkgs.nixlore.dev>
References: <171670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171670#issuecomment-1121991227
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gonna assume that the libbpf support is not that important, otherwise someone will complain :).

It wasn't enabled before either, so there should be no change, except preventing the configure-time check from running.
