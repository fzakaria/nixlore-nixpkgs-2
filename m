From: "tim-hilt" <tim-hilt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Fri, 28 May 2021 21:05:50 +0000
Message-ID: <124372.c850669470@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-850669470
X-GitHub-Login: tim-hilt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir How did you modify this file? The only way seems to be through `configuration.nix`. My `nix.conf` contains an empty `store-paths =`. Apparently the default value is an empty list, which seems to be what's set anyways. So I don't really have a clue on how I should remove that line entirely.
