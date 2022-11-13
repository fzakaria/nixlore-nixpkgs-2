From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Sun, 13 Nov 2022 20:02:47 +0000
Message-ID: <200914.c1312809280@nixpkgs.nixlore.dev>
In-Reply-To: <200914@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#issuecomment-1312809280
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a look at this, needs `xcodebuild` for Darwin but seems to then [require Swift as well](https://github.com/mpv-player/mpv/blob/master/meson.build#L1478) and that's not packaged for Darwin yet, which turns this into a bit of a blocker : / Being worked on in #189977 though \o/
