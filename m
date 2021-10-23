From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix systemd unit
Date: Sat, 23 Oct 2021 12:55:54 +0000
Message-ID: <141187.c950148677@nixpkgs.nixlore.dev>
In-Reply-To: <141187@nixpkgs.nixlore.dev>
References: <141187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141187#issuecomment-950148677
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, the current solution seems perfectly valid to me, thanks!

Just FYI, there's no need to add brackets to if-conditions in most cases (i.e. `if x > y then foo else bar` is perfectly fine), but that shouldn't block this PR, so I'll merge, just thought it's worth mentioning :)
