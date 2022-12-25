From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Sun, 25 Dec 2022 11:23:39 +0000
Message-ID: <207552.c1364665833@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1364665833
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll still need to compile mesa with LLVM 15 for any RX7000 series cards, though `llvmPackages_git` will suffice. (or alternatively you could use #194634)
