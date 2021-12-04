From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sat, 04 Dec 2021 12:20:45 +0000
Message-ID: <147658.r823264856@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#pullrequestreview-823264856
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with adding the opt-in parameter, but don't know if `NIX_LD_FLAGS` is the right approach, looking at the docs it seems like it should be.

Reviewed-by: rvolosatovs <rvolosatovs@users.noreply.github.com>
