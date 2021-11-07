From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs package org-20210519 fails to build, with a 404 error
Date: Sun, 07 Nov 2021 17:48:12 +0000
Message-ID: <144943.c962652886@nixpkgs.nixlore.dev>
In-Reply-To: <144943@nixpkgs.nixlore.dev>
References: <144943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144943#issuecomment-962652886
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution here should be to disable Org ELPA, since it is deprecated. `org` from `elpa.gnu.org` should work fine. See also nix-community/emacs-overlay#174.
