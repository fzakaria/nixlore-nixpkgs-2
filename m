From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Wed, 23 Mar 2022 02:43:23 +0000
Message-ID: <165125.c1075857491@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1075857491
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that your log message does not include the string `pw.conf` is a bit suspicious. Is there any chance systemd left a stale symlink in `~/.config/systemd/user` (as in #115492 or #145556) and you're actually running an old version of PipeWire? The `pw.conf` topic logger was introduced in PipeWire 0.3.38 (https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/52bd80aaa45c8b72699e9d1faca640de8d7564b2), which is why I'm asking.
