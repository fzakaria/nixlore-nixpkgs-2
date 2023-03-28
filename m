From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/auto-cpufreq: Add configuration support.
Date: Tue, 28 Mar 2023 22:17:08 +0000
Message-ID: <223645.c1487668987@nixpkgs.nixlore.dev>
In-Reply-To: <223645@nixpkgs.nixlore.dev>
References: <223645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223645#issuecomment-1487668987
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably, this doesn't need a release note entry, since there is no functional difference for existing users:
an empty `/etc/auto-cpufreq.conf` is created, when `services.auto-cpufreq.settings` is unset/default, but that doesn't change the behavior of `auto-cpufreq`.
