From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sun, 06 Jun 2021 17:56:54 +0000
Message-ID: <125600.c855437090@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855437090
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally my service just runs `anbox session-manager`at login so I know anbox is booted by the time that I get around to actually  testing it, and removes issues where the .desktop file just doesn't start it at all, and it's a lot easier to debug when session-manager is running in a service.

EDIT: also the Arch Wiki recommends running `anbox session-manager` as a user service
