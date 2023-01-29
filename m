From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: 4.3.1 -> 4.4.0
Date: Sun, 29 Jan 2023 15:27:45 +0000
Message-ID: <212702.c1407693294@nixpkgs.nixlore.dev>
In-Reply-To: <212702@nixpkgs.nixlore.dev>
References: <212702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212702#issuecomment-1407693294
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build is failing on darwin, may you fix it or mark it broken?

`> meson.build:94:2: ERROR: Dependency "wayland-client" not found, tried pkgconfig and framework`

I've had a look but I'm not sure why it would depend on this on darwin, so I marked it broken on darwin and aarch64 (same error-message in ofborg)
