From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mautrix: 0.19.11 -> 0.19.12
Date: Sun, 23 Apr 2023 10:56:07 +0000
Message-ID: <227545.c1519033214@nixpkgs.nixlore.dev>
In-Reply-To: <227545@nixpkgs.nixlore.dev>
References: <227545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227545#issuecomment-1519033214
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update contained breaking configuration changes so it should probably have a changelog not for users. It would also be good to notify the maintainers of nixos modules as they will need to update for the new configuration.

I have a fix for mautrix-facebook here: https://github.com/NixOS/nixpkgs/pull/227772

Does mautrix-telegram not have the same issue? I see a `--base-config` option for the registration but no reference to the example config for regular running.

These breaking  config updates are common so I think we should try to handle them gracefully.
