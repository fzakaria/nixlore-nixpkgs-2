From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup attempts chgrp as non-privileged user
Date: Fri, 27 Aug 2021 18:10:04 +0000
Message-ID: <111573.c907382343@nixpkgs.nixlore.dev>
In-Reply-To: <111573@nixpkgs.nixlore.dev>
References: <111573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111573#issuecomment-907382343
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have one of /var/lib/nextcloud/config, /var/lib/nextcloud/data, /var/lib/nextcloud/store-apps owned by a user/group which doesn't permit the user nextcloud to execute chgrp on them (e.g. root:root).

May I ask why this has happened? `/var/lib/nextcloud` is the home-dir of `nextcloud`, so I think it's fair to expect that `nextcloud` is allowed to change things in here.

If the other directories are e.g. mounts, it should be possible to change the owners properly, correct?

Unless I'm missing something, I'd prefer to close this because of that.
