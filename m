From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.2 -> 4.2.1
Date: Tue, 15 Jun 2021 00:39:52 +0000
Message-ID: <119176.c861083830@nixpkgs.nixlore.dev>
In-Reply-To: <119176@nixpkgs.nixlore.dev>
References: <119176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119176#issuecomment-861083830
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so this broke between the 4.2.1 bump and the 4.3 bump. Git bisect tells me that something in the #122068 staging-next cycle was the cause. @kira-bruneau, I think our macOS testing setups must differ in some way if https://github.com/NixOS/nixpkgs/pull/122492#issuecomment-837413608 succeeded for you. I'm on 10.15 with a sandboxed multi-user Nix install and getting the same errors as hydra.
