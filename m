From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] emacs: build pgtk variant with full image support
Date: Wed, 04 Jan 2023 18:53:31 +0000
Message-ID: <207347.c1371298530@nixpkgs.nixlore.dev>
In-Reply-To: <207347@nixpkgs.nixlore.dev>
References: <207347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207347#issuecomment-1371298530
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I have tested this and it works.  I cherry-picked the commit onto yesterday's `nixos-22.11` and used the `emacsPgtk` package from the emacs overlay.

@matthewbauer @Atemu @lovek323 @jwiegley Could one of you review this backport and also merge it, please?
