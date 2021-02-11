From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: mpd_clientlib -> libmpdclient
Date: Thu, 11 Feb 2021 16:08:35 +0000
Message-ID: <112774.r588725813@nixpkgs.nixlore.dev>
In-Reply-To: <112774@nixpkgs.nixlore.dev>
References: <112774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112774#pullrequestreview-588725813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a lot of unrelated changes in the treewide commit which make this really hard to review. I would prefer it if the treewide commit only changed the package and the formatting and cleanups would be one commit per packages.

Also treewide changes should be ideally 0 rebuilds.
