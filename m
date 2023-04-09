From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/auto-cpufreq: Add configuration support.
Date: Sun, 09 Apr 2023 18:59:41 +0000
Message-ID: <223645.c1501192451@nixpkgs.nixlore.dev>
In-Reply-To: <223645@nixpkgs.nixlore.dev>
References: <223645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223645#issuecomment-1501192451
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > an empty /etc/auto-cpufreq.conf is created, when services.auto-cpufreq.settings is unset/default, but that doesn't change the behavior of auto-cpufreq.
> 
> you can add mkIf (cfg.settings != {})
> 
> You're using /etc, but instead you can specify the --config option in ExecStart.

I'm aware, it just seemed unnecessary but I can do it anyhow.  :)
BRB
