From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgmatic: expose backup frequency interval
Date: Sun, 19 Feb 2023 01:23:31 +0000
Message-ID: <208841.c1435808581@nixpkgs.nixlore.dev>
In-Reply-To: <208841@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841#issuecomment-1435808581
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, what would be the best way for me to add that here? I'm not sure if these options are exposed at the moment.

Maybe properly defining a timer with `systemd.timers.borgmatic`, the startAt shorthand is really limiting.
