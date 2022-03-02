From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Wed, 02 Mar 2022 16:16:59 +0000
Message-ID: <156858.c1057108462@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1057108462
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which is not intuitive if you are running a wayland only environment:. Those would currently affected most: Many rely either directly or indirectly on logind.

`services.xserver` is a bit of a misnomer: https://github.com/NixOS/nixpkgs/issues/94799

Either way, enabling any wayland compositor should enable wayland support which should enable polkit.
