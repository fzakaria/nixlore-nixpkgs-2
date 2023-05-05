From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: fix util-linux dependencies in install script
Date: Fri, 05 May 2023 16:04:56 +0000
Message-ID: <227696.c1536469878@nixpkgs.nixlore.dev>
In-Reply-To: <227696@nixpkgs.nixlore.dev>
References: <227696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227696#issuecomment-1536469878
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To put numbers on this:

- This version: 886046720 bytes
- Using util-linux: 883949568 bytes
- Using util-linuxMinimal: 883949568 bytes

(iso_minimal.x86_64-linux)

So the best thing to do here would be to use util-linuxMinimal, the smallest util-linux variant that is already included in the minimal installer.  Sorry for the back and forth @aktaboot.
