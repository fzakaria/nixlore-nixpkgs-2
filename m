From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: compile schema
Date: Tue, 16 Aug 2022 14:01:21 +0000
Message-ID: <186965.c1216680466@nixpkgs.nixlore.dev>
In-Reply-To: <186965@nixpkgs.nixlore.dev>
References: <186965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186965#issuecomment-1216680466
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR:
```console
╰─λ swaync

(swaync:109967): GLib-GIO-ERROR **: 11:00:16.480: Settings schema 'org.erikreider.swaync' is not installed
fish: Job 1, 'swaync' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

After this PR, it runs without issues.
