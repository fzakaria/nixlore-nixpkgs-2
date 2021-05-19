From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: support for webrtc pipewire (needed for wayland native screen sharing support)
Date: Wed, 19 May 2021 20:42:23 +0000
Message-ID: <123724.c844457234@nixpkgs.nixlore.dev>
In-Reply-To: <123724@nixpkgs.nixlore.dev>
References: <123724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123724#issuecomment-844457234
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Importantly qutebrowser must be started with  `--qt-flag enable-features=WebRTCPipeWireCapturer` for this to actually work.
