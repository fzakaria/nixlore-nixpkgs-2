From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: 0.61.2 -> 0.63.0
Date: Mon, 11 Jul 2022 22:15:56 +0000
Message-ID: <181132.c1180921999@nixpkgs.nixlore.dev>
In-Reply-To: <181132@nixpkgs.nixlore.dev>
References: <181132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181132#issuecomment-1180921999
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to come from https://github.com/mesonbuild/meson/pull/9287, se we can fix it by setting hardeningDisable, but that doesn't seem great, especially since it's only needed for the tests. Ideas?
