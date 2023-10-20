From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: ignore redundant fallbackToPassword (systemd-initrd)
Date: Fri, 20 Oct 2023 23:44:30 +0000
Message-ID: <195758.c1773527235@nixpkgs.nixlore.dev>
In-Reply-To: <195758@nixpkgs.nixlore.dev>
References: <195758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195758#issuecomment-1773527235
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. @ElvishJerricco I don't understand your comment. I thought `headless` was to prevent fallbackToPassword behavior.

I guess we could make the option null, and then if true and not sysd-init, old behavior, if false and sysd-init, then use `headless`?
