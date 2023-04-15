From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 1.0.0 -> 1.1.0
Date: Sat, 15 Apr 2023 20:14:24 +0000
Message-ID: <226265.c1509951865@nixpkgs.nixlore.dev>
In-Reply-To: <226265@nixpkgs.nixlore.dev>
References: <226265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226265#issuecomment-1509951865
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Sounds like](https://mesonbuild.com/Release-notes-for-1-1-0.html#meson-install-now-supports-userpreferred-root-elevation-tools) these hacks might no longer be necessary:

Yep, the two packages with that hack build fine without them.  I've pushed a second commit removing it.
