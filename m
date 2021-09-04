From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sat, 04 Sep 2021 09:43:33 +0000
Message-ID: <136107.c912943746@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#issuecomment-912943746
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be preferable to focus on making pkgsStatic.pkgsLLVM.qtbase work and giveup on pkgsStatic.qtbase rather than hacking icu and postgresql to use llvm when compiling statically.
