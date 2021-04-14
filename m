From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_11: build from git
Date: Wed, 14 Apr 2021 17:27:40 +0000
Message-ID: <114828.c819690144@nixpkgs.nixlore.dev>
In-Reply-To: <114828@nixpkgs.nixlore.dev>
References: <114828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114828#issuecomment-819690144
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos what's wrong with just pushing it, and then whenever bitrot happens wait for the opensource fairies to open a PR?

i'm rather new to nix, but i'd certainly keep an eye on it while working on clasp, and do my best to fix things if they break.

is there a way to mark a package "non-essential", or "optional"? i.e. failing to build shouldn't cause any blockage. `llvmPackages_git` would be a good candidate. (that is, unless it would be used for building chromium)
