From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-cpp: 0.9.0 -> 1.0.0
Date: Sun, 13 Mar 2022 16:46:12 +0000
Message-ID: <163695.c1066139315@nixpkgs.nixlore.dev>
In-Reply-To: <163695@nixpkgs.nixlore.dev>
References: <163695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163695#issuecomment-1066139315
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could just "re-vendor" it. proxysql ships basically all of its dependencies as tarballs in their git repo, I've just opted to use most of them from nixpkgs instead. See [this patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/proxysql/makefiles.patch#L144) and some part of the derivation where their prometheus-cpp is replaced with ours.

Besides that, they've been mostly responsive, when I've interacted with them, so it's worth a try, just opening an issue.
Or maybe somebody could open a PR, if it's not too big of an API change.
