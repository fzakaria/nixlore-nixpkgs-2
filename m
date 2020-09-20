From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: 17.0.6 -> 17.0.9, 18.0.7 -> 18.0.9, 19.0.1 -> 19.0.3
Date: Sun, 20 Sep 2020 17:28:14 +0000
Message-ID: <97751.c695813366@nixpkgs.nixlore.dev>
In-Reply-To: <97751@nixpkgs.nixlore.dev>
References: <97751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97751#issuecomment-695813366
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* #98332 is a backport to 20.03 for all of the three commits. Since we support all of the three versions on this release it's fine to update all of them on this branch.
* #98333 (to be backported after merge) bumps `nextcloud18` and `nextcloud19`. `nextcloud17` can be removed since it will get out of maintenance soon, `nextcloud18` must stay though to ensure that users can seamlessly upgrade from v17 to v19 on 20.09 (it's not possible in Nextcloud to jump two majors forward, you have to do e.g. 17 -> 18 -> 19 to get to the current latest stable).
