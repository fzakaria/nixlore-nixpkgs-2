From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapcast: add pulseaudio support
Date: Sun, 07 Nov 2021 11:17:06 +0000
Message-ID: <144674.c962592037@nixpkgs.nixlore.dev>
In-Reply-To: <144674@nixpkgs.nixlore.dev>
References: <144674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144674#issuecomment-962592037
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Librespot does this which seems sensible to me: `withPulseAudio = config.pulseaudio or stdenv.isLinux;`. This also makes the config. option work
