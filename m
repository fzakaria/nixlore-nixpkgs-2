From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rt: 4.4.4 -> 5.0.1
Date: Sat, 08 May 2021 14:09:36 +0000
Message-ID: <120926.c835378585@nixpkgs.nixlore.dev>
In-Reply-To: <120926@nixpkgs.nixlore.dev>
References: <120926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120926#issuecomment-835378585
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sbourdeauducq: https://gist.github.com/ajs124/ff04ab14435908d914cf5cedbc56a52e

It's probably not generic enough + I removed the postgres config, because that uses our own postgres module. Although scrolling over it, I forgot to remove the sandbox and apparmor parameters for the systemd services.
Maybe it will be useful to you, but I don't really plan on putting this into nixpkgs.
