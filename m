From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Tue, 04 Aug 2020 18:22:08 +0000
Message-ID: <93584.r461047414@nixpkgs.nixlore.dev>
In-Reply-To: <93584@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#pullrequestreview-461047414
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM :+1: 

* Did anyone test this with live data yet? I just checked whether the "migration" to the new config works fine in a temporary VM network.
* We should mention this in the release notes. The rollout of the new config can take quite long due to the recursive `chgrp`.
