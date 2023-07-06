From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Thu, 06 Jul 2023 17:22:13 +0000
Message-ID: <236655.c1624040676@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#issuecomment-1624040676
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> xdg-open on nixos should work ok if xdgOpenUsePortal is enabled. This doesn't help with other distros as support for that hasn't been upstreamed into xdg-utils :/

This PR blocks access to dbus outright. So it won't work here without the use of something like `xdg-dbus-proxy`
