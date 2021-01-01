From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/setup.sh: fix consumeEntire in bash5
Date: Fri, 01 Jan 2021 06:27:28 +0000
Message-ID: <108101.c753269996@nixpkgs.nixlore.dev>
In-Reply-To: <108101@nixpkgs.nixlore.dev>
References: <108101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108101#issuecomment-753269996
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that it really adds much here, but I looked this up in the bash source:
- code itself https://git.savannah.gnu.org/cgit/bash.git/tree/builtins/read.def?h=bash-5.1#n374
- introduced at https://git.savannah.gnu.org/cgit/bash.git/commit/builtins/read.def?h=bash-5.1&id=d233b485e83c3a784b803fb894280773f16f2deb
- changelog entry https://git.savannah.gnu.org/cgit/bash.git/tree/CWRU/changelog#n2306
