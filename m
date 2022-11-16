From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: make sparseCheckout a list of strings
Date: Wed, 16 Nov 2022 10:34:22 +0000
Message-ID: <200082.c1316772226@nixpkgs.nixlore.dev>
In-Reply-To: <200082@nixpkgs.nixlore.dev>
References: <200082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200082#issuecomment-1316772226
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000: Since you originally said

> No, having the fetcher and the treewide change separate is nice.

Maybe you can decide/comment/argue for one or the other? I can't judge if commits should be squashed or separate. I would tend more to separating them, as before adding the treewide commit, only the warning would be triggered but everything should still work. Then the second commit to move (treewide) to the list-of-strings version.
