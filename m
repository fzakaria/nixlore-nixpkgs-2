From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zict: disable python 2 and 3.5.
Date: Mon, 14 Sep 2020 14:00:08 +0000
Message-ID: <97605.c692071783@nixpkgs.nixlore.dev>
In-Reply-To: <97605@nixpkgs.nixlore.dev>
References: <97605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97605#issuecomment-692071783
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you break this into 3 commits, one per file? You can do this with ``git reset --soft HEAD~1``, then individually commit & force-push ``git push -f``.

PR & commit titles should also be named something like ``python27Packages.zict: disable`` (NOTE the pythonPackages prefix especially).
Thanks for the PR!
