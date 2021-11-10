From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Wed, 10 Nov 2021 12:49:20 +0000
Message-ID: <144411.c965100964@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#issuecomment-965100964
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I change my branch to master then and mark this PR for backporting to 21.05?

Yes, although 21.05 only has a month and a half of support left, so aiming to get this into 21.05 (as opposed to 21.11) might be a bit optimistic.

New packages that don't work on master aren't usually accepted, even if they'd work on stable, but let's keep going for now and hope that upstream can make it work with GNOME 41 soon while we're working out other bits of this PR.
