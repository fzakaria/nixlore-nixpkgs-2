From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Fri, 29 Apr 2022 11:17:06 +0000
Message-ID: <169193.c1113187426@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1113187426
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I bet it doesn't/shouldn't. One could make `--use-remote-sudo` the default for `--flake` only, but that would be inconsistent for the call without flakes. Not saying it can't be done, just offering an explanation why it might not have been done. Pure speculation though.
