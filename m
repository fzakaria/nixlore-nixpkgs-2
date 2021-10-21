From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add gnome41Extensions
Date: Thu, 21 Oct 2021 18:46:40 +0000
Message-ID: <142215.c948905039@nixpkgs.nixlore.dev>
In-Reply-To: <142215@nixpkgs.nixlore.dev>
References: <142215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142215#issuecomment-948905039
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to split it into multiple commits (and I'm not against that):

- The changes to the `update-extensions.py` must come first. They are followed by the extensions update. Those should be in a commit together IMO because of consistency.
- The changes to `default.nix` can come later
- The changes to `extensionRenames.nix` can (and maybe should) be split into multiple commits, although it won't be trivial.

Depending on how perfectionist you are about this, I suggest recreating those changes from scratch.
