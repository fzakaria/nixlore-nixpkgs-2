From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook taints build environment with wrong/its stdenv
Date: Tue, 10 May 2022 14:39:41 +0000
Message-ID: <172249.c1122486854@nixpkgs.nixlore.dev>
In-Reply-To: <172249@nixpkgs.nixlore.dev>
References: <172249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172249#issuecomment-1122486854
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on my tests, adding `cctools` to `deps` on aarch64-darwin is enough to make the tests pass. Hopefully that's acceptable regarding the current issue.

I'll make a PR soon. EDIT: https://github.com/NixOS/nixpkgs/pull/172366
