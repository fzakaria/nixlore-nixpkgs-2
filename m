From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd randomly starting oneshot timer services when activating
Date: Fri, 28 Apr 2023 15:59:06 +0000
Message-ID: <228528.c1527771541@nixpkgs.nixlore.dev>
In-Reply-To: <228528@nixpkgs.nixlore.dev>
References: <228528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228528#issuecomment-1527771541
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to pin down at what point in a configuration activation this is happening. My bets are on `systemctl daemon-reload`, but I've no clue how to verify that given all the uncertainty surrounding this bug :/
