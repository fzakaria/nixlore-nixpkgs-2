From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/shells/fish: Fix completion file generator
Date: Sun, 29 May 2022 18:58:48 +0000
Message-ID: <175244.c1140505662@nixpkgs.nixlore.dev>
In-Reply-To: <175244@nixpkgs.nixlore.dev>
References: <175244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175244#issuecomment-1140505662
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream merged my fix I simply `fetchpatch` the patch in the fish package instead of manually amending the shell completions only.
