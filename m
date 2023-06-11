From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Sun, 11 Jun 2023 22:25:08 +0000
Message-ID: <236655.c1586360154@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#issuecomment-1586360154
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this looses my qt system style

I do think [calling bwrap upstream](https://github.com/PrismLauncher/PrismLauncher/pull/1160) right before launcher jars is a better way. It can solve all issues about the launcher itself. But I don't know how long does it take.

> (Binding `$HOME/.config` and `/run/current-system` fixes the style, but that’s a bit of a sledgehammer.)

I don't want to pass the whole `~/.config` since some apps store credentials here. Requiring `/run/current-system` is strange. Maybe there are some impure parts?
