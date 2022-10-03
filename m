From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: super-slicer 3D rendering broken in unstable
Date: Mon, 03 Oct 2022 17:32:19 +0000
Message-ID: <193135.c1265797935@nixpkgs.nixlore.dev>
In-Reply-To: <193135@nixpkgs.nixlore.dev>
References: <193135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193135#issuecomment-1265797935
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prusa folks did some digging and filed https://github.com/wxWidgets/wxWidgets/issues/22580 upstream, which looks like the bug superslicer hits with EGL. So, the option in #194021 should indeed be temporary until an upcoming wxwidgets relase :crossed_fingers:
