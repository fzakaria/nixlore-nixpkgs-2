From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sun, 24 Jan 2021 19:27:21 +0000
Message-ID: <110615.c766417704@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-766417704
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it builds and the config file looks ~~horrible~~ somewhat usable but the daemon fails to launch with: `pipewire[32692]: daemon 0x7ffde1ef2070: could not load module "libpipewire-module-metadata": Protocol error`. Need to figure out why that happens.

There are also a couple of config files for the media session that need to be generated...
