From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: 13.0 -> 14.0
Date: Sat, 28 Nov 2020 23:34:29 +0000
Message-ID: <105275.c735305012@nixpkgs.nixlore.dev>
In-Reply-To: <105275@nixpkgs.nixlore.dev>
References: <105275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105275#issuecomment-735305012
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've avoided making this PR also switch to meson because of the issue mentioned in the release notes (it'll forget user preferences: https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/1062)
