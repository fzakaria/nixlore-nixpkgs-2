From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Sun, 20 Aug 2023 15:11:14 +0000
Message-ID: <250306.c1685308474@nixpkgs.nixlore.dev>
In-Reply-To: <250306@nixpkgs.nixlore.dev>
References: <250306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250306#issuecomment-1685308474
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub won't let me upload it here, so here's a [gist for a minimalist version of the original commit](https://gist.githubusercontent.com/liketechnik/2be6df2fa77728239d545a0d155afcc4/raw/4d5cf1afe207315f999db06f0cb4b5b816150b38/0001-fix-adapters-pandoc-adjust-flag-for-requesting-atx-h.patch). That patch can be applied to the 0.9.6 version and allows the tests to pass again. 

---

Does this approach sound feasible to you? I would open a PR then...
