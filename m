From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: label the ephemeral coreutils-stage4 package"
Date: Tue, 19 Jul 2022 18:16:36 +0000
Message-ID: <179961.c1189406532@nixpkgs.nixlore.dev>
In-Reply-To: <179961@nixpkgs.nixlore.dev>
References: <179961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1189406532
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just here to mention that the home-manager CI tests are currently broken because of the extra `-stage4` (but it looks like this will fix it).

At what commit?  Both the PR which introduced the bug and the PR which fixed it were merged to `master` in the same commit, 2543ab976c892bbdc5afe5bc05fbdbdce264803d.  You should never have seen the unfixed code.
