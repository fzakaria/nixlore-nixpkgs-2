From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Wed, 15 Sep 2021 21:12:07 +0000
Message-ID: <136340.c920379404@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-920379404
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT, Unstable in the package name means that the version can refer to the latest revision at the time of updating. I don't see why ZFS should be special in this case. To me it sounds like you want a newer version of ZFS that isn't the newest revision available.

Well, we also do `nixUnstable` updates only if they're perfectly fine. Also, as said in the OP, there's an explicit definition of when zfsUnstable is supposed to be bumped!

However, it doesn't seem to me as if there's a majority supporting this change, so I'm a bit hesitant to merge currently.
