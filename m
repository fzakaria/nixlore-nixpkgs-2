From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: Respect NIXOS_OZONE_WL
Date: Thu, 28 Mar 2024 11:15:26 +0000
Message-ID: <250178.c2024939871@nixpkgs.nixlore.dev>
In-Reply-To: <250178@nixpkgs.nixlore.dev>
References: <250178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250178#issuecomment-2024939871
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we sure that we need to set these options though? Looking at the [recipe in the source repository](https://github.com/hacker1024/nixpkgs/blob/9b3d2a0c370a0d58e00f186c0b320df917475522/pkgs/applications/version-management/gitkraken/default.nix#L13) for this PR, I can see that the version is quite old (9.5.1 released on June 2023).
My point being that it would be great to know what motivated this change in the first place.

This change is still relevant - it launches GitKraken using Wayland (instead of XWayland) when the `NIXOS_OZONE_WL` environment variable is set, which is expected of most compatible Electron apps in Nixpkgs.

I have rebased on master.
