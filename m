From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: 27.2 -> 28.1
Date: Mon, 11 Apr 2022 04:18:33 +0000
Message-ID: <168076.c1094529441@nixpkgs.nixlore.dev>
In-Reply-To: <168076@nixpkgs.nixlore.dev>
References: <168076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168076#issuecomment-1094529441
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nativecomp` can be disabled by setting `no-native-compile` or `no-byte-compile` to non-nil.

I think that creating another definition for Emacs with native compilation (similar to [emacs-overlay](https://github.com/nix-community/emacs-overlay)) would be a good idea, leaving native compilation disabled for the `emacs` derivation.
