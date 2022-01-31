From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pulseaudio: remove broken support for 32bit on 64bit systems
Date: Mon, 31 Jan 2022 21:28:30 +0000
Message-ID: <157352.c1026229171@nixpkgs.nixlore.dev>
In-Reply-To: <157352@nixpkgs.nixlore.dev>
References: <157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157352#issuecomment-1026229171
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this!

Small note: this also drops (similarly broken) 32bit alsa support for jack and pipewire (removing the `libs` entries from those asoundrc's as well), perhaps update the PR title?
