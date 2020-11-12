From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 12 Nov 2020 23:25:15 +0000
Message-ID: <102547.c726402921@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-726402921
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has deprecated the libpulseaudio.so shim [and provides a systemd service to load pulse-bridge now](https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/798bcc10b139e3f38c255a71ac56d629e8778886). This makes packaging a lot easier since we don't have to patch files and there should no longer be socket conflicts with pulseaudio either.
