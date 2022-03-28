From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Mon, 28 Mar 2022 17:27:05 +0000
Message-ID: <165125.c1080941798@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1080941798
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this make the libpulseaudio dependency redundant?

not necessarily. With the `withPulseAudio` switch, it might be the case that someone will build it without pulse support. However, the logic right now assumes that this will always be true
