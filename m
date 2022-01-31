From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pulseaudio: remove broken support for 32bit on 64bit systems
Date: Mon, 31 Jan 2022 22:49:37 +0000
Message-ID: <157352.c1026289314@nixpkgs.nixlore.dev>
In-Reply-To: <157352@nixpkgs.nixlore.dev>
References: <157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157352#issuecomment-1026289314
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Small note: this also drops (similarly broken) 32bit alsa support for jack and pipewire (removing the `libs` entries from those asoundrc's as well), perhaps update the PR title?

@dtzWill That's a good point, but I'm considering changing the direction of this PR to fix the 32bit support (re-adding the alsa-lib patch that was removed) and deprecate the option rather than removing it right away. (see https://github.com/NixOS/nixpkgs/pull/157352#discussion_r795285011)

I'll update the PR title one way or the other though :+1:
