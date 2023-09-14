From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: suggest using `--runtime` on `systemctl edit`
Date: Thu, 14 Sep 2023 12:15:20 +0000
Message-ID: <252766.c1719336081@nixpkgs.nixlore.dev>
In-Reply-To: <252766@nixpkgs.nixlore.dev>
References: <252766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252766#issuecomment-1719336081
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No but they said they were OK with it, we should def. send a copy upstream, if Max is too busy I can send it with its author information today :)

i think the idea is to rewrite the patch so that it isn't nixos specific... place a check if `/etc/systemd/system` is read-only and then present a similar message that doesn't mention nixos by name - other distros could have an immutable `/etc` and benefit from this change as well
