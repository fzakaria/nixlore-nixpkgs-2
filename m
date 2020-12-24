From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/manual-config: prevent chmod errors when there is no arch specific Makefile
Date: Thu, 24 Dec 2020 04:40:49 +0000
Message-ID: <107473.c750737504@nixpkgs.nixlore.dev>
In-Reply-To: <107473@nixpkgs.nixlore.dev>
References: <107473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107473#issuecomment-750737504
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah the 501+ rebuild is because `manual-config.nix` is used by all kernels?
Should I target staging instead of master?
