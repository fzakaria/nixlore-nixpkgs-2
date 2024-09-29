From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev gets stuck after reload not initializing devices
Date: Sun, 29 Sep 2024 11:22:26 +0000
Message-ID: <182449.c2381318383@nixpkgs.nixlore.dev>
In-Reply-To: <182449@nixpkgs.nixlore.dev>
References: <182449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182449#issuecomment-2381318383
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lack of `USEC_INITIALIZED` is just indicative of an issue in udev. udev sets this parameter once it has initialized a device. But this is not happening here, at least for some devices after an udev restart.
