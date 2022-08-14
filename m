From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: Fix wrapOBS double-including the built-in plugins
Date: Sun, 14 Aug 2022 13:45:31 +0000
Message-ID: <186548.c1214381310@nixpkgs.nixlore.dev>
In-Reply-To: <186548@nixpkgs.nixlore.dev>
References: <186548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186548#issuecomment-1214381310
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This results in a double free and crash on exit when running on sway/pipewire.
```
double free or corruption (out)
fish: Job 1, 'obs' terminated by signal SIGABRT (Abort)
```

Wow, How did I not see this before.

> Please shout back if I'm missing contribution requirements.

Not that I'm aware, but I'm not that old here too. So I'll tag someone more experienced in welcome parties. (Cc @thiagokokada)

Meanwhile, I'll review and test this PR, thank you very much.
