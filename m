From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package removal request
Date: Wed, 04 Aug 2021 00:22:29 +0000
Message-ID: <132610.c892259978@nixpkgs.nixlore.dev>
In-Reply-To: <132610@nixpkgs.nixlore.dev>
References: <132610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132610#issuecomment-892259978
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainer ping: @oxalica 
you can read the reasoning for the patch here https://github.com/NixOS/nixpkgs/pull/94833
we may be able to extract/wrap the appimage and use that since we have support for packaging appimage's in a fhs env https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix
