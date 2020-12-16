From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add nativeComp packaging infrastructure
Date: Wed, 16 Dec 2020 19:47:07 +0000
Message-ID: <104010.c746906786@nixpkgs.nixlore.dev>
In-Reply-To: <104010@nixpkgs.nixlore.dev>
References: <104010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104010#issuecomment-746906786
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A protip for future readers:
If you want to use Nix as your only emacs package manager I recommend setting `(setq comp-deferred-compilation nil)` to avoid native compilation kicking in at runtime.
