From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Mon, 09 Nov 2020 19:41:54 +0000
Message-ID: <89775.c724235418@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-724235418
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Looks like Google did an in-place update of the `cmake` Linux package (i.e.
https://dl.google.com/android/repository/cmake-3.18.1-linux.zip now points to a different file), thus breaking the current `repo.json`. Glad you provided the `repoJson` option with which we were able to work around this! I suggest to re-generate it before merging, though.

In any case, great work! We've been using this branch for a few weeks now without a hitch :+1:  (Well, apart from the above one which of course is only Nix doing its job!)
