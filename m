From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.timezone fails on master: static timezone can be interactively changed when it shouldn't
Date: Mon, 03 Apr 2023 12:41:43 +0000
Message-ID: <224080.c1494254209@nixpkgs.nixlore.dev>
In-Reply-To: <224080@nixpkgs.nixlore.dev>
References: <224080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224080#issuecomment-1494254209
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @gdamjan #216826 broke this by removing our patch (systemd may support read-only /etc, but that doesn't mean it detects ours as read-only)

that was actually taken from @flokli 's PR https://github.com/NixOS/nixpkgs/pull/212624
