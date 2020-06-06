From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium is missing pipewire / #enable-webrtc-pipewire-capturer flag
Date: Sat, 06 Jun 2020 08:16:36 +0000
Message-ID: <89528.c640011004@nixpkgs.nixlore.dev>
In-Reply-To: <89528@nixpkgs.nixlore.dev>
References: <89528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89528#issuecomment-640011004
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, I'm currently already looking at it - pipewire wants to execute `pipewire-media-session`, but it's not in `$PATH`. We can patch `/src/daemon/pipewire.conf.in` to contain the absolute path. I'll check if it works and will get back to you.
