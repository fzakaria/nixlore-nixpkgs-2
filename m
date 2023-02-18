From: "InnovativeInventor" <InnovativeInventor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgmatic: expose backup frequency interval
Date: Sat, 18 Feb 2023 21:47:59 +0000
Message-ID: <208841.c1435776343@nixpkgs.nixlore.dev>
In-Reply-To: <208841@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841#issuecomment-1435776343
X-GitHub-Login: InnovativeInventor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are two additional directives in the upstream timer unit that worth handling: `Persistent=true` and `RandomizedDelaySec=3h`. They are both useful for backups, persistent allows the timer to be run immediately on next boot if you happen to miss it. While random delay avoids the thundering herd effect of a whole cluster backing up at the same time, stressing the backing storage.

Ok, what would be the best way for me to add that here? I'm not sure if these options are exposed at the moment.
