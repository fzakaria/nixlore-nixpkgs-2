From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: Pulse without pulseaudio
Date: Tue, 04 Oct 2022 16:21:14 +0000
Message-ID: <181350.c1267253671@nixpkgs.nixlore.dev>
In-Reply-To: <181350@nixpkgs.nixlore.dev>
References: <181350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181350#issuecomment-1267253671
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at a quick `rg hardware.pulseaudio.enable` at least the shairport-sync and gdm seem to be checking for whether pulseaudio is enabled but aren't covered by this PR yet.
