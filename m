From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Tue, 16 Nov 2021 02:29:48 +0000
Message-ID: <138180.c969705754@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-969705754
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note there is a worrisome comment regarding post 1.1.7 versions:

> > This will be fixed in upcoming 495 driver. Until then, downgrading to 1.1.7 is the best option.

> So you are saying future versions of egl-wayland will need driver version 495 or newer? Where does this leave users of Kepler? It was reported that 470 would be the last version to support that generation of GPU. Will a future version of egl-wayland be fixed to work with the 470 version, or will the driver fix be backported?

https://github.com/NVIDIA/egl-wayland/issues/40#issuecomment-930286036

Seems like 1.1.9 require nvidia 495 or later drivers.
