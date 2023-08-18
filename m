From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Heroic Games Launcher and dependencies
Date: Fri, 18 Aug 2023 19:48:17 +0000
Message-ID: <246288.c1684368100@nixpkgs.nixlore.dev>
In-Reply-To: <246288@nixpkgs.nixlore.dev>
References: <246288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246288#issuecomment-1684368100
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Steam shortcuts patch makes the Steam shortcuts point at the `heroic` wrapper as the executable instead of the Electron binary, which is 1) in the store and may disappear and 2) the wrong thing to run anyway.

The Discord RPC patch is an ugly workaround for xdg-mime freaking out when launched in steam-session. I'm not entirely sure why disabling it in Heroic doesn't seem to make it not trigger.
