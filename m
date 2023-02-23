From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Thu, 23 Feb 2023 21:07:06 +0000
Message-ID: <217402.c1442432787@nixpkgs.nixlore.dev>
In-Reply-To: <217402@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#issuecomment-1442432787
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little bit confused whether or not I'm doing something wrong here. When you run `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`, the build outputs should be in `./result/bin`, right? For some reason there's nothing there, and it doesn't say anything was built in the report files. But ofborg doesn't seem to be giving any errors? This derivation is working in my personal config.
