From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libcamera-apps
Date: Sat, 02 Mar 2024 13:18:07 +0000
Message-ID: <231147.c1974795163@nixpkgs.nixlore.dev>
In-Reply-To: <231147@nixpkgs.nixlore.dev>
References: <231147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231147#issuecomment-1974795163
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's `rpicam-apps` now. Unfortunately, it's exclusively for the Raspberry Pi as it doesn't compile using the upstream libcamera library. It requires using Raspberry Pi's fork of libcamera. It would be nice to have. The `rpicam-detect` tool is really useful for playing around with object detection.
