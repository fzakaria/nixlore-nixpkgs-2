From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polychromatic: fix qt5 wrapper to contain all required libraries
Date: Thu, 24 Nov 2022 14:46:38 +0000
Message-ID: <202449.c1326546952@nixpkgs.nixlore.dev>
In-Reply-To: <202449@nixpkgs.nixlore.dev>
References: <202449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202449#issuecomment-1326546952
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to squash the commits, and rename the commit message (and the PR title) to something like:
`polychromatic: fix libxcb and icon on waybar`
Use the commit description to tell what's still not working, not the message.
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes

(Also, recommendation: next time don't work directly on the master branch, create a new branch instead)
