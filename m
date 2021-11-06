From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Sat, 06 Nov 2021 00:54:54 +0000
Message-ID: <144811.c962297275@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-962297275
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe we should actually fix the `systemd-bootd` activation, since it shouldn't leave the system in a broken state if it fails.
