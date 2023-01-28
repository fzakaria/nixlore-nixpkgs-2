From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcl8690cdwlpr: Make it installable on x86_64-linux
Date: Sat, 28 Jan 2023 04:37:50 +0000
Message-ID: <212486.c1407289833@nixpkgs.nixlore.dev>
In-Reply-To: <212486@nixpkgs.nixlore.dev>
References: <212486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212486#issuecomment-1407289833
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like a strange omission, because it works without a hitch.

In the line 34: `interpreter=${pkgs.pkgsi686Linux.glibc}/lib/ld-linux.so.2`, maybe was the reason for that :thinking:
