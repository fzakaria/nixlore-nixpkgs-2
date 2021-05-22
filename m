From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: support for webrtc pipewire (needed for wayland native screen sharing support)
Date: Sat, 22 May 2021 22:32:11 +0000
Message-ID: <123724.c846471457@nixpkgs.nixlore.dev>
In-Reply-To: <123724@nixpkgs.nixlore.dev>
References: <123724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123724#issuecomment-846471457
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The QT changes broke the `qt514.qtwebengine` build, as that version of Qt doesn't seem to know about this configure flag, and also increases the build closure unnecessarily. Fix in https://github.com/NixOS/nixpkgs/pull/124078.
