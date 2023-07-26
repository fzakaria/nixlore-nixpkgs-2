From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: add a patch to fix emacs easypg
Date: Wed, 26 Jul 2023 08:23:07 +0000
Message-ID: <245479.c1651212688@nixpkgs.nixlore.dev>
In-Reply-To: <245479@nixpkgs.nixlore.dev>
References: <245479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245479#issuecomment-1651212688
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is already merged to the gnupg master, it's just not backported to the STABLE-BRANCH-2-4 branch for some reason. They also suggest to apply it for distributions in one of the latest comments in that thread.

Have you tested this emacs-only wokaround? Could it break something if we completely remove waiting for gpg statuses?
