From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_16: init at 0.16
Date: Mon, 21 Nov 2022 23:00:59 +0000
Message-ID: <201453.r1189041448@nixpkgs.nixlore.dev>
In-Reply-To: <201453@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453#pullrequestreview-1189041448
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot @peterhoeg! LGTM now :)

I was surprised that fnott builds with a newer wlroots version (as there are always so many breaking changes) so I noticed that it doesn't actually depend on it and replaced the third commit to remove the unnecessary dependency.

We could avoid the rebuilds by keeping the order of the build inputs but I guess that doesn't really matter / isn't worth it so it should be good to go now :)

Edit: Oh, and sorry for the delayed review :o

Reviewed-by: primeos <primeos@users.noreply.github.com>
