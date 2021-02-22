From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of mercurial aborts with assertion failed (size_ < capacity_) in attr-set.hh
Date: Mon, 22 Feb 2021 01:35:15 +0000
Message-ID: <112465.c782981085@nixpkgs.nixlore.dev>
In-Reply-To: <112465@nixpkgs.nixlore.dev>
References: <112465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112465#issuecomment-782981085
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also observed this crash when installing `mercurial` on my non-M1 macOS machine and on Linux. Upgrading Nix didn't fix the crash, but switching to nixpkgs-20.09 did fix the crash.
