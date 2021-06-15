From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.2 -> 4.2.1
Date: Tue, 15 Jun 2021 16:38:14 +0000
Message-ID: <119176.c861655802@nixpkgs.nixlore.dev>
In-Reply-To: <119176@nixpkgs.nixlore.dev>
References: <119176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119176#issuecomment-861655802
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think our macOS testing setups must differ in some way if #122492 (comment) succeeded for you.

Oh right, yeah sorry I had the sandbox disabled because there were some problems with it on Big Sur: https://github.com/NixOS/nix/issues/4658. I think the fix should be available in `nixUnstable`, so I will try it out. I also originally tested this in a VM, but I now have an actual Mac I can test this on.
