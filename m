From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] systemd: 245.6 -> 246
Date: Wed, 12 Aug 2020 10:31:37 +0000
Message-ID: <94354.c672792116@nixpkgs.nixlore.dev>
In-Reply-To: <94354@nixpkgs.nixlore.dev>
References: <94354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94354#issuecomment-672792116
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends how these are used inside systemd as well. systemd itself should probably still be able to find the correct locations to its binaries while switching from one generation to another, or while it mounts `/run/current-system` by itself (in case we do that with systemd-in-initrd)
