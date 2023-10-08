From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add udev-gothic-font and udev-gothic-nf-font
Date: Sun, 08 Oct 2023 11:34:01 +0000
Message-ID: <259668.c1752004890@nixpkgs.nixlore.dev>
In-Reply-To: <259668@nixpkgs.nixlore.dev>
References: <259668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259668#issuecomment-1752004890
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I understood, but I have already made commit. How can I change the committed message? 

You can use git-rebase for this https://git-scm.com/docs/git-rebase . We also need to squash the commits. We need one for your addition to the maintainers list and one for each package. Then you can do a force-push.

> Also, I'm new to Nix-lang and don't really understand the by-name structure, so can I ask you about that?

Sure, but I hope that the readme already covers almost everything.
