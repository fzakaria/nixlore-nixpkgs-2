From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcjs.stm: Fix evaluation error
Date: Wed, 22 Dec 2021 18:59:36 +0000
Message-ID: <151800.c999796878@nixpkgs.nixlore.dev>
In-Reply-To: <151800@nixpkgs.nixlore.dev>
References: <151800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151800#issuecomment-999796878
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What prevents us, if I may ask?
Potential eval solution: `builtins.seq something.ghcjs.something pkgs.emptyFile`
