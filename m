From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskell: Fix with-packages-wrapper MacOS linker hack for GHC 8.8
Date: Fri, 29 May 2020 09:27:24 +0000
Message-ID: <89156.c635873196@nixpkgs.nixlore.dev>
In-Reply-To: <89156@nixpkgs.nixlore.dev>
References: <89156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89156#issuecomment-635873196
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@soareschen Is this related to https://github.com/NixOS/nixpkgs/pull/87881 or https://github.com/NixOS/nixpkgs/pull/78738?

It seems like this is similar to https://github.com/NixOS/nixpkgs/pull/78738, but I don't understand why this PR is so much simpler than https://github.com/NixOS/nixpkgs/pull/78738.

If these are related, it is quite unfortunate we missed updating `with-packages-wrapper` in https://github.com/NixOS/nixpkgs/pull/78738.

Is there some sort of common functionality between those two nix files you could factor out into a separate file?
