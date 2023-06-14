From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: update `emacs2nix` and elpa-devel packages
Date: Wed, 14 Jun 2023 18:11:31 +0000
Message-ID: <237756.c1591761669@nixpkgs.nixlore.dev>
In-Reply-To: <237756@nixpkgs.nixlore.dev>
References: <237756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237756#issuecomment-1591761669
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please anyone fix this `shell-command-plus` duplication!

Sorry, I removed it.

Has this duplication occurred before? I would not have expected the change I made to `emacs2nix` (https://github.com/nix-community/emacs2nix/commit/e5389c3d7be9c3af135f022d86c61767d41c364f) to result in this kind of thing. I will see if I can fix it at the Haskell level.
