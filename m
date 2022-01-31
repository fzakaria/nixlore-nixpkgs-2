From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: don't assert for hardened malloc, use scudo instead
Date: Mon, 31 Jan 2022 19:01:08 +0000
Message-ID: <157430.c1026105970@nixpkgs.nixlore.dev>
In-Reply-To: <157430@nixpkgs.nixlore.dev>
References: <157430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157430#issuecomment-1026105970
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we could do with an environment variable that causes `/etc/ld-nix.so.preload` to be ignored. It would probably also need to be considered "unsafe" and ignored for setuid binaries.
